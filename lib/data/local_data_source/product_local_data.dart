import 'package:main_flu/domain/entities/category_entities.dart';
import 'package:main_flu/domain/entities/product_entities.dart';

class ProductLocalData {
  static List<ProductEntities> getProducts() {
    return [
       ProductEntities(
    id: 1,
    name: 'Travel Backpack',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FMotorola-Edge-60-Fusion-5G-blue-9377.jpg&w=640&q=100',
    price: '\$120',
    sku: 'TB001',
    details: 'Durable backpack suitable for long travel and hiking.',
    tags: ['travel', 'backpack', 'adventure'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-4492512.png?f=webp&w=256')
  ),
  ProductEntities(
    id: 2,
    name: 'Gourmet Pizza',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FMotorola-Edge-60-Pro-5G-grape-7285.jpg&w=640&q=100',
    price: '\$15',
    sku: 'FD001',
    details: 'Delicious Italian pizza with fresh ingredients.',
    tags: ['food', 'pizza', 'italian'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-8903822.png?f=webp&w=256')
  ),
  ProductEntities(
    id: 3,
    name: 'Electric Guitar',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FMotorola-Edge-60-5G-green-7133.jpg&w=640&q=100',
    price: '\$450',
    sku: 'MU001',
    details: 'High-quality electric guitar perfect for beginners and pros.',
    tags: ['music', 'guitar', 'electric'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-12517806.png?f=webp&w=256')
  ),
  ProductEntities(
    id: 4,
    name: 'Gaming Laptop',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FiPhone-16e-black-3605.jpg&w=640&q=100',
    price: '\$1200',
    sku: 'LP001',
    details: 'High-performance laptop for gaming and heavy tasks.',
    tags: ['laptop', 'gaming', 'computer'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-12517806.png?f=webp&w=256')
  ),
  ProductEntities(
    id: 5,
    name: 'Soccer Ball',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FMotorola-Edge-60-Fusion-5G-blue-9377.jpg&w=640&q=100',
    price: '\$25',
    sku: 'SP001',
    details: 'Professional quality soccer ball for indoor and outdoor use.',
    tags: ['sports', 'soccer', 'ball'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-12517806.png?f=webp&w=256')
  ),
  ProductEntities(
    id: 6,
    name: 'VR Headset',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FMotorola-Edge-60-Fusion-5G-blue-9377.jpg&w=640&q=100',
    price: '\$300',
    sku: 'GM001',
    details: 'Immersive virtual reality headset for gaming and simulations.',
    tags: ['gaming', 'vr', 'technology'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-12517806.png?f=webp&w=256')
  ),
  ProductEntities(
    id: 7,
    name: 'Italian Pasta',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FMotorola-Edge-60-Fusion-5G-blue-9377.jpg&w=640&q=100',
    price: '\$12',
    sku: 'FD002',
    details: 'Fresh pasta with authentic Italian taste and ingredients.',
    tags: ['food', 'pasta', 'italian'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-12517806.png?f=webp&w=256')
  ),
  ProductEntities(
    id: 8,
    name: 'Restaurant Chair',
    product_image: 'https://www.applegadgetsbd.com/_next/image?url=https%3A%2F%2Fadminapi.applegadgetsbd.com%2Fstorage%2Fmedia%2Fmedium%2FMotorola-Edge-60-Fusion-5G-blue-9377.jpg&w=640&q=100',
    price: '\$50',
    sku: 'RS001',
    details: 'Comfortable chair suitable for restaurants and cafes.',
    tags: ['furniture', 'restaurant', 'chair'],
    category: CategoryEntites(name: 'Travel', category_image: 'https://cdn.iconscout.com/icon/premium/png-512-thumb/transparency-icon-svg-download-png-12517806.png?f=webp&w=256')
  ),
    ];
  }

}