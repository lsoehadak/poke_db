extension TitleCaseExtension on String {
  String toTitleCase() {
    if (isEmpty) return '';
    return toLowerCase()
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }
}
