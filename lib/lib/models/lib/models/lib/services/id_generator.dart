
class IdGenerator {
  IdGenerator._();

  static const String _prefix = '241800';

  /// Creates a formatted PawID number.
  ///
  /// Example: 24180001
  ///
  /// The final number must be assigned and checked
  /// by the backend to guarantee global uniqueness.
  static String formatCatId(int sequence) {
    if (sequence < 1) {
      throw ArgumentError('Sequence must be greater than zero.');
    }

    return '$_prefix${sequence.toString().padLeft(2, '0')}';
  }

  /// Creates a formatted user ID.
  static String formatUserId(int sequence) {
    if (sequence < 1) {
      throw ArgumentError('Sequence must be greater than zero.');
    }

    return '$_prefix${sequence.toString().padLeft(2, '0')}';
  }
}
