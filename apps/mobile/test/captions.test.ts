import { describe, expect, it } from "vitest";

import { captionAt, syntheticCaptions } from "../src/domain/captions";

describe("captionAt", () => {
  it("selects the active caption", () => {
    expect(captionAt(syntheticCaptions, 6)).toContain("real place");
  });

  it("returns an empty string outside the timeline", () => {
    expect(captionAt(syntheticCaptions, 100)).toBe("");
  });
});

