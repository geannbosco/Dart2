import 'cliente.dart';
import 'venda_item.dart';

class Venda {
  Cliente cliente;
  List<VendaItem> itens;

  Venda({
    required this.cliente,
    this.itens = const [],
  });

  double get valorTotal {
    return itens.fold(0.0, (soma, item) => soma + item.totalItem);
  }

  @override
  String toString() {
    String resumo = '--- Resumo da Venda ---\n';
    resumo += '${cliente.toString()}\n';
    resumo += '\nItens:\n';
    for (var item in itens) {
      resumo += '  - ${item.toString()}\n';
    }
    resumo += '\nTotal: R\$ ${valorTotal.toStringAsFixed(2)}';
    return resumo;
  }
}
