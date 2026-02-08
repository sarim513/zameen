import 'package:flutter/material.dart';
import '../models/property.dart';
import '../services/api_service.dart';
import '../widgets/property_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List<Property> _properties = [];
  List<String> _cities = [];
  String? _selectedCategory;
  String? _selectedCity;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final properties = await _apiService.getProperties(
        category: _selectedCategory,
        city: _selectedCity,
      );
      final cities = await _apiService.getCities();
      setState(() {
        _properties = properties;
        _cities = cities;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading properties')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildFilters(),
            Expanded(child: _buildPropertyList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Find Your Dream Property',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Buy, Rent or Sell properties with ease',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      color: Color(0xFFF5F7FA),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2))],
              ),
              child: DropdownButton<String>(
                value: _selectedCategory,
                hint: Text('Category'),
                isExpanded: true,
                underline: SizedBox(),
                items: ['All', 'rent', 'buy', 'sale'].map((cat) {
                  return DropdownMenuItem(
                    value: cat == 'All' ? null : cat,
                    child: Text(cat == 'All' ? 'All Categories' : cat.toUpperCase()),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedCategory = value);
                  _loadData();
                },
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2))],
              ),
              child: DropdownButton<String>(
                value: _selectedCity,
                hint: Text('City'),
                isExpanded: true,
                underline: SizedBox(),
                items: ['All', ..._cities].map((city) {
                  return DropdownMenuItem(
                    value: city == 'All' ? null : city,
                    child: Text(city == 'All' ? 'All Cities' : city),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedCity = value);
                  _loadData();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertyList() {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator(color: Color(0xFF667EEA)));
    }

    if (_properties.isEmpty) {
      return Center(
        child: Text(
          'No properties found',
          style: TextStyle(color: Colors.grey, fontSize: 18),
        ),
      );
    }

    return Container(
      color: Color(0xFFF5F7FA),
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _properties.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: PropertyCard(property: _properties[index]),
          );
        },
      ),
    );
  }
}
