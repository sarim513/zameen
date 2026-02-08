import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/property.dart';
import '../services/api_service.dart';

class PropertyDetailScreen extends StatefulWidget {
  final String propertyId;

  const PropertyDetailScreen({Key? key, required this.propertyId}) : super(key: key);

  @override
  _PropertyDetailScreenState createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  final ApiService _apiService = ApiService();
  Property? _property;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProperty();
  }

  Future<void> _loadProperty() async {
    try {
      final property = await _apiService.getPropertyById(widget.propertyId);
      setState(() {
        _property = property;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Color(0xFFF5F7FA),
        body: Center(child: CircularProgressIndicator(color: Color(0xFF667EEA))),
      );
    }

    if (_property == null) {
      return Scaffold(
        backgroundColor: Color(0xFFF5F7FA),
        appBar: AppBar(
          title: Text('Property Details'),
          backgroundColor: Color(0xFF667EEA),
        ),
        body: Center(child: Text('Property not found')),
      );
    }

    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: Color(0xFF667EEA),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                _property!.images.isNotEmpty ? _property!.images[0] : 'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=1200',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: Icon(Icons.home, size: 100, color: Colors.grey),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              padding: EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _property!.title,
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50)),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(_property!.category).withOpacity(0.9),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          _property!.category.toUpperCase(),
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.grey, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${_property!.address}, ${_property!.area}, ${_property!.city}',
                          style: TextStyle(color: Colors.grey[600], fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    ).createShader(bounds),
                    child: Text(
                      'PKR ${NumberFormat('#,##,###').format(_property!.price)}',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    children: [
                      if (_property!.bedrooms != null) _buildFeature(Icons.bed, '${_property!.bedrooms} Beds'),
                      if (_property!.bathrooms != null) _buildFeature(Icons.bathtub, '${_property!.bathrooms} Baths'),
                      if (_property!.size != null) _buildFeature(Icons.square_foot, '${_property!.size} sqft'),
                    ],
                  ),
                  SizedBox(height: 30),
                  Text('Description', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50))),
                  SizedBox(height: 12),
                  Text(_property!.description, style: TextStyle(fontSize: 16, height: 1.6, color: Colors.grey[700])),
                  if (_property!.features.isNotEmpty) ...[
                    SizedBox(height: 30),
                    Text('Features', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50))),
                    SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _property!.features.map((f) => Chip(
                        label: Text(f),
                        backgroundColor: Color(0xFFE8F5E9),
                        labelStyle: TextStyle(fontWeight: FontWeight.w500),
                      )).toList(),
                    ),
                  ],
                  SizedBox(height: 30),
                  Text('Contact Owner', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50))),
                  SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFF8F9FA), Color(0xFFE9ECEF)],
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.person, color: Color(0xFF667EEA)),
                          title: Text(_property!.ownerName, style: TextStyle(fontWeight: FontWeight.w600)),
                          contentPadding: EdgeInsets.zero,
                        ),
                        ListTile(
                          leading: Icon(Icons.phone, color: Color(0xFF667EEA)),
                          title: Text(_property!.ownerPhone, style: TextStyle(fontWeight: FontWeight.w600)),
                          contentPadding: EdgeInsets.zero,
                        ),
                        if (_property!.ownerEmail != null)
                          ListTile(
                            leading: Icon(Icons.email, color: Color(0xFF667EEA)),
                            title: Text(_property!.ownerEmail!, style: TextStyle(fontWeight: FontWeight.w600)),
                            contentPadding: EdgeInsets.zero,
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(IconData icon, String text) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(15),
        margin: EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: Color(0xFF667EEA)),
            SizedBox(width: 8),
            Expanded(child: Text(text, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'rent': return Colors.blue;
      case 'buy': return Colors.green;
      case 'sale': return Colors.red;
      default: return Colors.grey;
    }
  }
}
