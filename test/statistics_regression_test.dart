import "package:flutter_test/flutter_test.dart";

void main() {
  int mastered(List<String> correct, int total) =>
      correct.toSet().length.clamp(0, total);

  test("No answers means zero mastered", () {
    expect(mastered([], 500), 0);
  });

  test("Eight correct answers do not mean 498 mastered", () {
    expect(mastered(List.generate(8, (i) => "Q$i"), 500), 8);
  });

  test("Repeated answers do not inflate mastered count", () {
    expect(mastered(["Q1", "Q1", "Q2"], 500), 2);
  });

  test("Mastered count cannot exceed question pool", () {
    expect(mastered(List.generate(510, (i) => "Q$i"), 500), 500);
  });

  test("Reset learning progress means zero mastered", () {
    final correct = ["Q1", "Q2"];
    expect(mastered(correct, 500), 2);
    correct.clear();
    expect(mastered(correct, 500), 0);
  });
}
