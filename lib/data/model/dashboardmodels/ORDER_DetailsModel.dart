
class OrderDetailsmodel{

  final String name;
  final int qauntidade;
  final double    valor;
  OrderDetailsmodel(
  {required this.name, required this.valor ,required this.qauntidade
}
      );
  factory OrderDetailsmodel.fromMap(Map<String,dynamic>data ){
    return OrderDetailsmodel(name: data['Nome'],
        valor: (data['valor'] as num).toDouble(),
        qauntidade: data['Quantidade']);
  }
}


