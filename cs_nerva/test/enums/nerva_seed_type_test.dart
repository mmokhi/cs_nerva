import 'package:cs_nerva/cs_nerva.dart';
import 'package:test/test.dart';

void main() {
  group("$NervaSeedType", () {
    test("contains only the 25-word value", () {
      expect(NervaSeedType.values.length, 1);
    });

    test("value is correct", () {
      expect(NervaSeedType.twentyFive.index, 0);
    });

    test("value is accessible by index", () {
      expect(NervaSeedType.values[0], NervaSeedType.twentyFive);
    });

    test("toString returns correct value", () {
      expect(NervaSeedType.twentyFive.toString(), "NervaSeedType.twentyFive");
    });
  });
}
