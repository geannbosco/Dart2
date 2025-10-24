import 'cliente.dart';
import 'produto.dart';
import 'venda_item.dart';
import 'venda.dart';

void main() {
  var cliente = Cliente(nome: 'Maria Souza', cpf: 12345678900);

  var p1 = Produto(codigo: 1, nome: 'Camisa', preco: 80.0, desconto: 0.10);
  var p2 = Produto(codigo: 2, nome: 'Calça Jeans', preco: 120.0);
  var p3 = Produto(codigo: 3, nome: 'Tênis', preco: 250.0, desconto: 0.05);

  var venda = Venda(
    cliente: cliente,
    itens: [
      VendaItem(produto: p1, quantidade: 2),
      VendaItem(produto: p2),
      VendaItem(produto: p3),
    ],
  );

  print(venda.toString());
}
