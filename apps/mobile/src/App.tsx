import { useState } from "react";
import { Pressable, SafeAreaView, ScrollView, StatusBar, StyleSheet, Text, View } from "react-native";

import { NarrationControls } from "./components/NarrationControls";
import { PanoramaViewer } from "./components/PanoramaViewer";
import { landmark, manifest } from "./domain/content";

type Screen = "catalog" | "detail" | "viewer" | "sources";

function PrimaryButton({ label, onPress }: { label: string; onPress: () => void }): React.JSX.Element {
  return (
    <Pressable accessibilityRole="button" onPress={onPress} style={({ pressed }) => [styles.primaryButton, pressed && styles.pressed]}>
      <Text style={styles.primaryButtonText}>{label}</Text>
    </Pressable>
  );
}

function BackButton({ onPress }: { onPress: () => void }): React.JSX.Element {
  return (
    <Pressable accessibilityRole="button" accessibilityLabel="Go back" onPress={onPress} style={styles.backButton}>
      <Text style={styles.backButtonText}>Back</Text>
    </Pressable>
  );
}

function FixtureBadge(): React.JSX.Element {
  return (
    <View accessible accessibilityLabel="Artistic confidence. Synthetic engineering fixture." style={styles.badge}>
      <Text style={styles.badgeText}>ARTISTIC · SYNTHETIC FIXTURE</Text>
    </View>
  );
}

export default function App(): React.JSX.Element {
  const [screen, setScreen] = useState<Screen>("catalog");

  return (
    <SafeAreaView style={styles.safeArea}>
      <StatusBar barStyle="light-content" backgroundColor="#0c1714" />
      <ScrollView contentContainerStyle={styles.page}>
        <Text style={styles.wordmark}>TOURGUY</Text>

        {screen === "catalog" && (
          <>
            <Text accessibilityRole="header" style={styles.hero}>History, with the uncertainty left in.</Text>
            <Text style={styles.lead}>Choose a supported place manually. Location permission is not required.</Text>
            <Pressable accessibilityRole="button" accessibilityLabel={`Select ${landmark.name}`} onPress={() => setScreen("detail")} style={styles.card}>
              <Text style={styles.eyebrow}>AVAILABLE OFFLINE · DEMONSTRATION</Text>
              <Text style={styles.cardTitle}>{landmark.name}</Text>
              <Text style={styles.body}>{landmark.summary}</Text>
              <FixtureBadge />
            </Pressable>
            <Text style={styles.notice}>No authentic historical site or licensed reconstruction has been approved yet.</Text>
          </>
        )}

        {screen === "detail" && (
          <>
            <BackButton onPress={() => setScreen("catalog")} />
            <Text accessibilityRole="header" style={styles.title}>{landmark.name}</Text>
            <Text style={styles.era}>{landmark.era}</Text>
            <FixtureBadge />
            <View style={styles.panel}>
              <Text style={styles.panelTitle}>What you are about to see</Text>
              <Text style={styles.body}>{manifest.description.en}</Text>
              <Text style={styles.disclosure}>{manifest.historicalClaim}</Text>
            </View>
            <PrimaryButton label="Take Me Back" onPress={() => setScreen("viewer")} />
          </>
        )}

        {screen === "viewer" && (
          <>
            <BackButton onPress={() => setScreen("detail")} />
            <Text accessibilityRole="header" style={styles.title}>{manifest.title.en}</Text>
            <FixtureBadge />
            <PanoramaViewer />
            <NarrationControls />
            <PrimaryButton label="Sources, confidence & rights" onPress={() => setScreen("sources")} />
          </>
        )}

        {screen === "sources" && (
          <>
            <BackButton onPress={() => setScreen("viewer")} />
            <Text accessibilityRole="header" style={styles.title}>Sources and reconstruction confidence</Text>
            <View style={styles.panel}>
              <Text style={styles.panelTitle}>Confidence: artistic</Text>
              <Text style={styles.body}>This scene is a procedurally generated engineering fixture. It contains no historical assertions and depicts no real location.</Text>
            </View>
            <View style={styles.panel}>
              <Text style={styles.panelTitle}>Historical sources</Text>
              <Text style={styles.body}>None. Authentic packs cannot be released without approved claim-level sources and a named qualified reviewer.</Text>
            </View>
            <View style={styles.panel}>
              <Text style={styles.panelTitle}>Rights and attribution</Text>
              <Text style={styles.body}>{manifest.license.attribution}</Text>
              <Text style={styles.meta}>Offline redistribution: allowed for this fixture</Text>
              <Text style={styles.meta}>Commercial historical use: not approved</Text>
            </View>
            <Text style={styles.transcriptTitle}>Full transcript</Text>
            <Text style={styles.body}>This is a synthetic engineering demonstration. It does not depict a real place, historical period, or archaeological reconstruction. Use touch to look around, and open Sources to review its artistic confidence label.</Text>
          </>
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const colors = { background: "#0c1714", surface: "#14251f", text: "#f3f7f5", muted: "#afc2ba", accent: "#f6bf63", green: "#7fc7ae" };

const styles = StyleSheet.create({
  safeArea: { flex: 1, backgroundColor: colors.background },
  page: { padding: 22, paddingBottom: 48, gap: 18 },
  wordmark: { color: colors.accent, fontSize: 15, fontWeight: "900", letterSpacing: 3 },
  hero: { color: colors.text, fontSize: 42, lineHeight: 46, fontWeight: "900", letterSpacing: -1.2, maxWidth: 560 },
  title: { color: colors.text, fontSize: 32, lineHeight: 38, fontWeight: "900", letterSpacing: -0.7 },
  lead: { color: colors.muted, fontSize: 18, lineHeight: 27 },
  body: { color: colors.muted, fontSize: 17, lineHeight: 25 },
  card: { backgroundColor: colors.surface, borderRadius: 26, borderColor: "#29443a", borderWidth: 1, padding: 22, gap: 12 },
  eyebrow: { color: colors.green, fontSize: 12, fontWeight: "900", letterSpacing: 1.4 },
  cardTitle: { color: colors.text, fontSize: 25, fontWeight: "800" },
  era: { color: colors.green, fontSize: 18, fontWeight: "700" },
  badge: { alignSelf: "flex-start", backgroundColor: "#3d3221", borderColor: "#8a6d3a", borderWidth: 1, borderRadius: 8, paddingHorizontal: 10, paddingVertical: 7 },
  badgeText: { color: "#ffe1a8", fontWeight: "900", fontSize: 11, letterSpacing: 0.8 },
  notice: { color: "#d5b98b", fontSize: 15, lineHeight: 22 },
  panel: { backgroundColor: colors.surface, borderRadius: 20, padding: 18, gap: 8 },
  panelTitle: { color: colors.text, fontSize: 19, fontWeight: "800" },
  disclosure: { color: "#ffe1a8", fontSize: 16, fontWeight: "800", marginTop: 6 },
  meta: { color: colors.green, fontSize: 14 },
  transcriptTitle: { color: colors.text, fontSize: 21, fontWeight: "800", marginTop: 4 },
  primaryButton: { minHeight: 58, alignItems: "center", justifyContent: "center", backgroundColor: colors.accent, borderRadius: 29, paddingHorizontal: 24 },
  primaryButtonText: { color: "#17231f", fontSize: 17, fontWeight: "900" },
  pressed: { opacity: 0.78 },
  backButton: { minHeight: 44, alignSelf: "flex-start", justifyContent: "center", paddingHorizontal: 4 },
  backButtonText: { color: colors.green, fontSize: 17, fontWeight: "800" },
});

