class DataError<T> {
  final T message;
  final int? code;

  DataError(
    this.message,
    this.code,
  );
  
}
