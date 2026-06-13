import 'package:cs_nerva/cs_nerva.dart';
import 'package:test/test.dart';

void main() {
  group("$MinConfirms", () {
    test("contains one values", () {
      expect(MinConfirms.values.length, 1);
    });

    test("each confirmation type has the correct associated value", () {
      expect(MinConfirms.nerva.value, 15);
    });

    test("values are accessible by index", () {
      expect(MinConfirms.values[0], MinConfirms.nerva);
    });

    test("toString returns correct value", () {
      expect(MinConfirms.nerva.toString(), "MinConfirms.nerva");
    });
  });
}
