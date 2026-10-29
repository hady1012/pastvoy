export type Caption = Readonly<{
  startSeconds: number;
  endSeconds: number;
  text: string;
}>;

export const syntheticCaptions: readonly Caption[] = [
  {
    startSeconds: 0,
    endSeconds: 5.5,
    text: "This is a synthetic engineering demonstration.",
  },
  {
    startSeconds: 5.5,
    endSeconds: 11,
    text: "It does not depict a real place, historical period, or archaeological reconstruction.",
  },
  {
    startSeconds: 11,
    endSeconds: 17,
    text: "Use touch to look around, and open Sources to review its artistic confidence label.",
  },
] as const;

export function captionAt(captions: readonly Caption[], seconds: number): string {
  return captions.find((caption) => seconds >= caption.startSeconds && seconds < caption.endSeconds)?.text ?? "";
}

