/// Quita acentos y pasa a minúsculas: "Sentadilla Búlgara" -> "sentadilla bulgara".
/// Así la búsqueda funciona aunque escribas sin tildes (tarea 1.10).
String normalizeForSearch(String input) {
  const from = 'áàäâãéèëêíìïîóòöôõúùüûñç';
  const to = 'aaaaaeeeeiiiiooooouuuunc';
  final lower = input.toLowerCase().trim();
  final buf = StringBuffer();
  for (final ch in lower.split('')) {
    final i = from.indexOf(ch);
    buf.write(i == -1 ? ch : to[i]);
  }
  return buf.toString();
}
