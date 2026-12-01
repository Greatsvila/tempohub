class DurationFormatter {
  static String format(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return '$hours:$minutes:$seconds';
  }

  static String shortFormat(Duration duration) {
    if (duration.inSeconds < 60) {
      return '${duration.inSeconds} s';
    }
    if (duration.inMinutes < 60) {
      return '${duration.inMinutes} min';
    }

    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    return '${hours}h${minutes.toString().padLeft(2, '0')}';
  }
}
