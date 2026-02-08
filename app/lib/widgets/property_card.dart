import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/property.dart';
import '../screens/property_detail_screen.dart';

class PropertyCard extends StatelessWidget {
  final Property property;

  const PropertyCard({Key? key, required this.property}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PropertyDetailScreen(propertyId: property.id),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.network(
                    property.images.isNotEmpty ? property.images[0] : 'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=800',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 220,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                        child: Icon(Icons.home, size: 80, color: Colors.grey),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 15,
                  right: 15,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(property.category).withOpacity(0.9),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                      property.category.toUpperCase(),
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.title,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${property.area}, ${property.city}',
                          style: TextStyle(color: Colors.grey[600], fontSize: 14),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      if (property.bedrooms != null) ..[
                        Icon(Icons.bed, size: 18, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('${property.bedrooms}', style: TextStyle(color: Colors.grey[700])),
                        SizedBox(width: 15),
                      ],
                      if (property.bathrooms != null) ..[
                        Icon(Icons.bathtub, size: 18, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('${property.bathrooms}', style: TextStyle(color: Colors.grey[700])),
                        SizedBox(width: 15),
                      ],
                      if (property.size != null) ..[
                        Icon(Icons.square_foot, size: 18, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('${property.size} sqft', style: TextStyle(color: Colors.grey[700])),
                      ],
                    ],
                  ),
                  SizedBox(height: 15),
                  Container(
                    padding: EdgeInsets.only(top: 15),
                    decoration: BoxDecoration(
                      border: Border(top: BorderSide(color: Colors.grey[200]!, width: 2)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                          ).createShader(bounds),
                          child: Text(
                            'PKR ${NumberFormat('#,##,###').format(property.price)}',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            property.propertyType,
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF667EEA)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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
