import { lessonAnswer, lessonCards } from "./lesson.ts";

Deno.test("lesson sources must be bounded nonempty text", () => {
  for (
    const input of [
      [],
      [null],
      [" "],
      ["abc", 1],
      ["x".repeat(24001)],
      Array(33).fill("x"),
    ]
  ) {
    if (lessonCards(input)) throw new Error("Invalid lesson accepted");
  }
  if (!lessonCards(["A lesson"])) throw new Error("Lesson rejected");
});

Deno.test("only supported excerpts or abstention pass", () => {
  const cards = [
    "Speed is distance divided by time.",
    "Mass is measured in kg.",
  ];
  for (
    const invalid of [
      "not JSON",
      '{"index":0,"quote":"kg"}',
      '{"index":3,"quote":"Speed"}',
      '{"index":0,"quote":""}',
    ]
  ) {
    try {
      lessonAnswer(invalid, cards);
    } catch {
      continue;
    }
    throw new Error("Unsupported output accepted");
  }
  lessonAnswer('{"index":-1,"quote":""}', cards);
  lessonAnswer('{"index":1,"quote":"Mass is measured in kg."}', cards);
});
