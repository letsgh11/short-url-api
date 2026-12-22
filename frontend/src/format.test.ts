import { describe, expect, it } from "vitest";
import { formatClicks } from "./format";

describe("formatClicks", () => {
  it.each([
    [0, "0 klików"],
    [1, "1 klik"],
    [2, "2 kliki"],
    [4, "4 kliki"],
    [5, "5 klików"],
    [11, "11 klików"],
    [12, "12 klików"],
    [14, "14 klików"],
    [21, "21 klików"],
    [22, "22 kliki"],
    [25, "25 klików"],
    [101, "101 klików"],
    [112, "112 klików"],
    [122, "122 kliki"],
  ])("%i → %s", (count, expected) => {
    expect(formatClicks(count)).toBe(expected);
  });
});
