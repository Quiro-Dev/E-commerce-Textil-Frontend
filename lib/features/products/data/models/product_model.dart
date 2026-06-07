class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final bool isNew;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isNew = false,
  });
}

// 🛍️ LISTA DE PRUEBA (MOCK DATA)
// Aquí inventamos sábanas y toallas para rellenar el diseño
const List<Product> mockProducts = [
  Product(
    id: '1',
    name: 'Sábanas Algodón Egipcio 400 Hilos',
    price: 180000,
    imageUrl: 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af', // Foto de una cama/sábana limpia
    category: 'Sábanas',
    isNew: true,
  ),
  Product(
    id: '2',
    name: 'Cobija Térmica Flannel King Size',
    price: 120000,
    imageUrl: 'https://images.unsplash.com/photo-1543294001-f7cbfe92237e', // Foto de cobijas/textiles
    category: 'Cobijas',
  ),
  Product(
    id: '3',
    name: 'Set de Toallas de Baño Premium (3 pzas)',
    price: 85000,
    imageUrl: 'https://images.unsplash.com/photo-1616627561950-9f746e330187', // Foto de toallas
    category: 'Toallas',
    isNew: true,
  ),
  Product(
    id: '4',
    name: 'Edredón Plumón de Ganso Ultra Suave',
    price: 320000,
    imageUrl: 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85',
    category: 'Cobijas',
  ),
];