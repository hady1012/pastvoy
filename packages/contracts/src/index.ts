import { z } from "zod";

const sha256 = z.string().regex(/^[a-f0-9]{64}$/, "Expected a lowercase SHA-256 digest");
const safeAssetPath = z
  .string()
  .min(1)
  .max(240)
  .refine((value) => !value.startsWith("/") && !value.includes("..") && !value.includes("\\"), {
    message: "Asset paths must be relative and traversal-safe",
  });

export const localeSchema = z.enum(["en", "he", "ar"]);
export const evidenceConfidenceSchema = z.enum(["documented", "inferred", "artistic"]);

export const assetSchema = z.object({
  id: z.string().min(1).max(80),
  kind: z.enum(["panorama", "fallback_image", "narration", "subtitles", "thumbnail"]),
  path: safeAssetPath,
  mediaType: z.string().min(3).max(100),
  bytes: z.number().int().positive().max(500_000_000),
  sha256,
  width: z.number().int().positive().max(32_768).optional(),
  height: z.number().int().positive().max(16_384).optional(),
  locale: localeSchema.optional(),
});

export const historicalSourceSchema = z.object({
  id: z.string().min(1).max(80),
  title: z.string().min(1).max(300),
  authorOrInstitution: z.string().min(1).max(200),
  reference: z.string().min(1).max(500),
  rightsNote: z.string().min(1).max(500),
  retrievedAt: z.iso.date(),
});

export const contentPackManifestSchema = z
  .object({
    schemaVersion: z.literal(1),
    packId: z.string().min(1).max(100),
    experienceId: z.string().min(1).max(100),
    version: z.string().regex(/^\d+\.\d+\.\d+$/),
    minimumAppVersion: z.string().regex(/^\d+\.\d+\.\d+$/),
    title: z.partialRecord(localeSchema, z.string().min(1).max(200)).refine((titles) => Boolean(titles.en), {
      message: "English title is required",
    }),
    description: z.partialRecord(localeSchema, z.string().min(1).max(1000)).refine(
      (descriptions) => Boolean(descriptions.en),
      { message: "English description is required" },
    ),
    evidenceConfidence: evidenceConfidenceSchema,
    syntheticFixture: z.boolean(),
    historicalClaim: z.string().min(1).max(1000),
    assets: z.array(assetSchema).min(2).max(100),
    sources: z.array(historicalSourceSchema).max(100),
    license: z.object({
      owner: z.string().min(1).max(200),
      licenseName: z.string().min(1).max(200),
      attribution: z.string().min(1).max(500),
      offlineRedistributionAllowed: z.boolean(),
      commercialUseAllowed: z.boolean(),
      expiresAt: z.iso.date().nullable(),
    }),
    reviewed: z.object({
      status: z.enum(["fixture", "pending", "approved", "rejected"]),
      reviewer: z.string().max(200).nullable(),
      reviewedAt: z.iso.datetime().nullable(),
    }),
  })
  .superRefine((manifest, context) => {
    const ids = new Set<string>();
    for (const [index, asset] of manifest.assets.entries()) {
      if (ids.has(asset.id)) {
        context.addIssue({
          code: "custom",
          path: ["assets", index, "id"],
          message: `Duplicate asset id: ${asset.id}`,
        });
      }
      ids.add(asset.id);
    }

    if (!manifest.syntheticFixture && manifest.sources.length === 0) {
      context.addIssue({
        code: "custom",
        path: ["sources"],
        message: "Production historical packs require at least one source",
      });
    }

    if (manifest.reviewed.status === "approved" && !manifest.reviewed.reviewer) {
      context.addIssue({
        code: "custom",
        path: ["reviewed", "reviewer"],
        message: "Approved packs require a named reviewer",
      });
    }
  });

export type ContentPackManifest = z.infer<typeof contentPackManifestSchema>;
export type ContentAsset = z.infer<typeof assetSchema>;
export type Locale = z.infer<typeof localeSchema>;

export function parseContentPackManifest(value: unknown): ContentPackManifest {
  return contentPackManifestSchema.parse(value);
}

export function selectLocalizedText(
  values: Partial<Record<Locale, string>>,
  requested: Locale,
): string {
  return values[requested] ?? values.en ?? Object.values(values)[0] ?? "";
}

