import { Canvas, useFrame, useLoader } from "@react-three/fiber/native";
import { Asset } from "expo-asset";
import { Gyroscope } from "expo-sensors";
import { Suspense, useCallback, useEffect, useMemo, useRef, useState } from "react";
import { ActivityIndicator, Image, PanResponder, Pressable, StyleSheet, Text, View } from "react-native";
import { ClampToEdgeWrapping, LinearFilter, SRGBColorSpace, TextureLoader } from "three";

import { ErrorBoundary } from "./ErrorBoundary";

const panorama4kSource = require("../../../../content/fixtures/synthetic-panorama-v1/assets/panorama-4k.png");
const panorama8kSource = require("../../../../content/fixtures/synthetic-panorama-v1/assets/panorama-8k.png");

type Quality = "4K" | "8K";
type SceneProps = {
  yaw: number;
  pitch: number;
  source: number;
  onFirstFrame: () => void;
  onFps: (fps: number) => void;
};

function PanoramaScene({ yaw, pitch, source, onFirstFrame, onFps }: SceneProps): React.JSX.Element {
  const asset = Asset.fromModule(source);
  const texture = useLoader(TextureLoader, asset.uri);
  const frameCount = useRef(0);
  const sampleStartedAt = useRef(performance.now());
  const firstFrameRecorded = useRef(false);
  texture.colorSpace = SRGBColorSpace;
  texture.minFilter = LinearFilter;
  texture.wrapS = ClampToEdgeWrapping;

  useFrame(({ camera }) => {
    camera.rotation.order = "YXZ";
    camera.rotation.set(pitch, yaw, 0);

    if (!firstFrameRecorded.current) {
      firstFrameRecorded.current = true;
      onFirstFrame();
    }

    frameCount.current += 1;
    const now = performance.now();
    const elapsed = now - sampleStartedAt.current;
    if (elapsed >= 1000) {
      onFps((frameCount.current * 1000) / elapsed);
      frameCount.current = 0;
      sampleStartedAt.current = now;
    }
  });

  return (
    <mesh scale={[-1, 1, 1]}>
      <sphereGeometry args={[12, 64, 40]} />
      <meshBasicMaterial map={texture} toneMapped={false} />
    </mesh>
  );
}

function StaticFallback(): React.JSX.Element {
  return (
    <View style={styles.fallback}>
      <Image source={panorama4kSource} resizeMode="cover" style={StyleSheet.absoluteFill} accessibilityIgnoresInvertColors />
      <View style={styles.fallbackNotice}>
        <Text style={styles.fallbackTitle}>Static panorama fallback</Text>
        <Text style={styles.fallbackText}>The interactive renderer is unavailable. Narration, captions, and sources remain accessible.</Text>
      </View>
    </View>
  );
}

export function PanoramaViewer(): React.JSX.Element {
  const [yaw, setYaw] = useState(0);
  const [pitch, setPitch] = useState(0);
  const [gyroEnabled, setGyroEnabled] = useState(false);
  const [forceFallback, setForceFallback] = useState(false);
  const [quality, setQuality] = useState<Quality>("4K");
  const [fps, setFps] = useState<number | null>(null);
  const [firstFrameMs, setFirstFrameMs] = useState<number | null>(null);
  const loadStartedAt = useRef(performance.now());
  const startAngles = useRef({ yaw: 0, pitch: 0 });

  const recordFirstFrame = useCallback(() => {
    setFirstFrameMs((current) => current ?? performance.now() - loadStartedAt.current);
  }, []);

  const recordFps = useCallback((value: number) => setFps(value), []);

  const panResponder = useMemo(
    () =>
      PanResponder.create({
        onStartShouldSetPanResponder: () => true,
        onMoveShouldSetPanResponder: () => true,
        onPanResponderGrant: () => {
          startAngles.current = { yaw, pitch };
        },
        onPanResponderMove: (_event, gesture) => {
          setYaw(startAngles.current.yaw - gesture.dx * 0.005);
          setPitch(Math.max(-1.25, Math.min(1.25, startAngles.current.pitch - gesture.dy * 0.004)));
        },
      }),
    [pitch, yaw],
  );

  useEffect(() => {
    if (!gyroEnabled) return undefined;
    Gyroscope.setUpdateInterval(50);
    const subscription = Gyroscope.addListener(({ x, y }) => {
      setYaw((current) => current - y * 0.012);
      setPitch((current) => Math.max(-1.25, Math.min(1.25, current - x * 0.012)));
    });
    return () => subscription.remove();
  }, [gyroEnabled]);

  const reset = (): void => {
    setYaw(0);
    setPitch(0);
  };

  const selectQuality = (nextQuality: Quality): void => {
    loadStartedAt.current = performance.now();
    setFirstFrameMs(null);
    setFps(null);
    setQuality(nextQuality);
  };

  const panoramaSource = quality === "4K" ? panorama4kSource : panorama8kSource;

  return (
    <View style={styles.container}>
      <View style={styles.canvas} accessibilityLabel="Interactive synthetic panorama" {...panResponder.panHandlers}>
        {forceFallback ? (
          <StaticFallback />
        ) : (
          <ErrorBoundary fallback={<StaticFallback />}>
            <Canvas camera={{ fov: 70, position: [0, 0, 0.01] }}>
              <Suspense fallback={null}>
                <PanoramaScene
                  key={quality}
                  yaw={yaw}
                  pitch={pitch}
                  source={panoramaSource}
                  onFirstFrame={recordFirstFrame}
                  onFps={recordFps}
                />
              </Suspense>
            </Canvas>
            <View pointerEvents="none" style={styles.loadingBadge}>
              {firstFrameMs === null && <ActivityIndicator color="#f6bf63" size="small" />}
              <Text style={styles.loadingText}>
                {firstFrameMs === null
                  ? `Loading ${quality}`
                  : `${quality} · first frame ${Math.round(firstFrameMs)} ms · ${fps === null ? "sampling FPS" : `${fps.toFixed(1)} FPS`}`}
              </Text>
            </View>
          </ErrorBoundary>
        )}
      </View>
      <View style={styles.controls}>
        <Pressable accessibilityRole="button" accessibilityLabel="Reset panorama orientation" onPress={reset} style={styles.controlButton}>
          <Text style={styles.controlText}>Reset view</Text>
        </Pressable>
        <Pressable
          accessibilityRole="switch"
          accessibilityLabel="Use device motion to look around"
          accessibilityState={{ checked: gyroEnabled }}
          onPress={() => setGyroEnabled((enabled) => !enabled)}
          style={[styles.controlButton, gyroEnabled && styles.controlActive]}
        >
          <Text style={styles.controlText}>Motion {gyroEnabled ? "on" : "off"}</Text>
        </Pressable>
        <Pressable
          accessibilityRole="switch"
          accessibilityLabel="Use static accessible fallback"
          accessibilityState={{ checked: forceFallback }}
          onPress={() => setForceFallback((enabled) => !enabled)}
          style={[styles.controlButton, forceFallback && styles.controlActive]}
        >
          <Text style={styles.controlText}>Static {forceFallback ? "on" : "off"}</Text>
        </Pressable>
        <Pressable
          accessibilityRole="button"
          accessibilityLabel={`Use ${quality === "4K" ? "8K" : "4K"} panorama for the M1 benchmark`}
          onPress={() => selectQuality(quality === "4K" ? "8K" : "4K")}
          style={styles.controlButton}
        >
          <Text style={styles.controlText}>Test {quality === "4K" ? "8K" : "4K"}</Text>
        </Pressable>
      </View>
      <Text style={styles.benchmarkNote}>M1 instrumentation only: record the displayed first-frame and FPS samples for both texture tiers.</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { gap: 10 },
  canvas: { height: 360, overflow: "hidden", borderRadius: 24, backgroundColor: "#0a1210" },
  fallback: { flex: 1, justifyContent: "flex-end" },
  fallbackNotice: { backgroundColor: "rgba(5, 12, 10, 0.84)", padding: 16 },
  fallbackTitle: { color: "#ffffff", fontWeight: "800", fontSize: 16 },
  fallbackText: { color: "#d6e3dd", marginTop: 4, lineHeight: 20 },
  loadingBadge: { position: "absolute", top: 12, alignSelf: "center", flexDirection: "row", alignItems: "center", gap: 8, backgroundColor: "rgba(5, 12, 10, 0.72)", borderRadius: 18, paddingHorizontal: 12, paddingVertical: 8 },
  loadingText: { color: "#ffffff", fontWeight: "700" },
  controls: { flexDirection: "row", flexWrap: "wrap", gap: 8 },
  controlButton: { minHeight: 44, justifyContent: "center", borderRadius: 22, borderColor: "#688078", borderWidth: 1, paddingHorizontal: 14 },
  controlActive: { backgroundColor: "#315c4f", borderColor: "#7fc7ae" },
  controlText: { color: "#edf5f0", fontWeight: "700" },
  benchmarkNote: { color: "#aabeb6", fontSize: 12, lineHeight: 17 },
});

