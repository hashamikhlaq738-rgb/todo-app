class ProductCard extends StatelessWidget {
  final String name;
  final String price;

  ProductCard({required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag, size: 50),
          SizedBox(height: 10),
          Text(name, style: TextStyle(fontSize: 18)),
          Text("\$$price", style: TextStyle(color: Colors.green)),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("$name added to cart")),
              );
            },
            child: Text("Add to Cart"),
          )
        ],
      ),
    );
  }
}