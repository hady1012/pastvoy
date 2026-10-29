import rawManifest from "../../../../content/fixtures/synthetic-panorama-v1/manifest.json";
import { parseContentPackManifest } from "@tourguy/contracts";

export const manifest = parseContentPackManifest(rawManifest);

export const landmark = {
  id: "synthetic-demonstration-site",
  name: "Synthetic Demonstration Site",
  summary: "An engineering fixture that depicts no real landmark or historical period.",
  era: "No historical era — synthetic fixture",
} as const;

