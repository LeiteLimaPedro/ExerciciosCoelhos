// ESW 4°A
// Exercício Simulação com Coelhos
// Autor: Pedro Vinicius Leite Lima de Oliveira
// RA: 151638-2023


void main() {

  // Inicio do experimento
  int mes = 0;
  double coelhosAdultos = 2;
  double coelhosJovens = 0;

  print('Início do experimento: População de coelhos: ${coelhosJovens + coelhosAdultos}, Jovens $coelhosJovens, Adultos $coelhosAdultos');

  for (mes = 1; mes <= 24; mes++) {

    if (mes > 12) {
      // Reduzindo a população em 75% (mantendo apenas 25%), 
      // ou seja, pegamos 1/4 da quantidade original de coelhos adultos e jovens
      coelhosAdultos = (coelhosAdultos ~/ 4).toDouble();
      coelhosJovens = (coelhosJovens ~/ 4).toDouble();
    }

    // Jovens viram adultos
    coelhosAdultos += coelhosJovens;
    coelhosJovens = 0;

    // Adultos geram novos jovens
    coelhosJovens += coelhosAdultos;

    final total = coelhosJovens + coelhosAdultos;

    if (mes <= 12) {
      print('Fim do Mês $mes: População de coelhos: $total, Jovens $coelhosJovens, Adultos $coelhosAdultos');
    } else {
      print('Fim do Mês $mes (com predador): População de coelhos: $total, Jovens $coelhosJovens, Adultos $coelhosAdultos');
    }
  }
}