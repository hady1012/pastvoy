import { useAudioPlayer, useAudioPlayerStatus } from "expo-audio";
import { Pressable, StyleSheet, Text, View } from "react-native";

import { captionAt, syntheticCaptions } from "../domain/captions";

const narrationSource = require("../../../../content/fixtures/synthetic-panorama-v1/assets/narration-en.wav");

export function NarrationControls(): React.JSX.Element {
  const player = useAudioPlayer(narrationSource);
  const status = useAudioPlayerStatus(player);
  const currentCaption = captionAt(syntheticCaptions, status.currentTime);

  const toggle = (): void => {
    if (status.playing) player.pause();
    else player.play();
  };

  const restart = (): void => {
    player.seekTo(0);
    player.play();
  };

  return (
    <View style={styles.container} accessibilityLabel="Narration and captions">
      <View style={styles.actions}>
        <Pressable
          accessibilityRole="button"
          accessibilityLabel={status.playing ? "Pause narration" : "Play narration"}
          accessibilityState={{ selected: status.playing }}
          onPress={toggle}
          style={styles.button}
        >
          <Text style={styles.buttonText}>{status.playing ? "Pause" : "Play narration"}</Text>
        </Pressable>
        <Pressable accessibilityRole="button" accessibilityLabel="Restart narration" onPress={restart} style={styles.secondaryButton}>
          <Text style={styles.secondaryButtonText}>Restart</Text>
        </Pressable>
      </View>
      <Text accessibilityLiveRegion="polite" style={styles.caption}>
        {currentCaption || "Captions will appear here when narration plays."}
      </Text>
      <Text style={styles.time}>{Math.floor(status.currentTime)}s / {Math.ceil(status.duration || 17)}s</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { gap: 10 },
  actions: { flexDirection: "row", gap: 10 },
  button: { minHeight: 48, justifyContent: "center", borderRadius: 24, backgroundColor: "#f6bf63", paddingHorizontal: 20 },
  buttonText: { color: "#17231f", fontSize: 16, fontWeight: "800" },
  secondaryButton: { minHeight: 48, justifyContent: "center", borderRadius: 24, borderColor: "#8ba89c", borderWidth: 1, paddingHorizontal: 18 },
  secondaryButtonText: { color: "#edf5f0", fontSize: 16, fontWeight: "700" },
  caption: { minHeight: 48, color: "#ffffff", fontSize: 17, lineHeight: 24, fontWeight: "600" },
  time: { color: "#aabeb6", fontVariant: ["tabular-nums"] },
});

