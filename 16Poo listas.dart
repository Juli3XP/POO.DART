class Producto {
  final String nombre;
  final double precio;

  const Producto({required this.nombre, required this.precio});
}

class CarritoDeCompras {
  final List<Producto> _productos = [];

  void agregarProducto(Producto producto) {
    _productos.add(producto);
  }

  double calcularTotal() {
    double total = 0;
    for (var producto in _productos) {
      total += producto.precio;
    }
    return total;
  }

  List<Producto> get productos => _productos;
}

void main() {
  final producto1 = Producto(nombre: "Camiseta", precio: 29.99);
  final producto2 = Producto(nombre: "Pantalón", precio: 49.99);
  final producto3 = Producto(nombre: "Zapatos", precio: 89.99);

  final carrito = CarritoDeCompras();

  carrito.agregarProducto(producto1);
  carrito.agregarProducto(producto2);
  carrito.agregarProducto(producto3);

  print("Total del carrito: \$${carrito.calcularTotal()}");

  print("Productos en el carrito:");
  for (var p in carrito.productos) {
    print("- ${p.nombre}: \$${p.precio}");
  }
}
