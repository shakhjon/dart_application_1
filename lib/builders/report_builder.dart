/// Builder Pattern: step-by-step construction of a report string.
class ReportBuilder {
  final StringBuffer _buf = StringBuffer();

  ReportBuilder title(String t) {
    _buf.writeln('=== $t ===');
    return this;
  }

  ReportBuilder addSection(String s) {
    _buf.writeln(s);
    return this;
  }

  String build() {
    _buf.writeln('=== End of report ===');
    return _buf.toString();
  }
}
