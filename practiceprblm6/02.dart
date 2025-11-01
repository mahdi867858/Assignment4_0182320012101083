class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  void show() {
    print('ID: $id, Name: $name, Price: \$${price}');
  }
}

void main() {
  var houses = [
    House(1, 'Dream Villa', 250000),
    House(2, 'Green Cottage', 180000),
    House(3, 'Sky Residency', 300000),
  ];

  for (var house in houses) {
    house.show();
  }
}
