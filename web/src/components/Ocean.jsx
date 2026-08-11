import { Canvas, useFrame, useThree } from "@react-three/fiber";
import { useMemo, useRef } from "react";
import * as THREE from "three";
import { usePageScroll } from "../context/ScrollContext";
import { useMotionValueEvent } from "framer-motion";

const vertexShader = `
  uniform float uTime;
  uniform float uScroll;
  uniform vec2 uMouse;
  varying float vElev;

  float wave(vec2 p, float freq, float amp, float speed, vec2 dir) {
    return sin(dot(p, dir) * freq + uTime * speed) * amp;
  }

  void main() {
    vec3 pos = position;
    float wx = wave(pos.xz, 0.35, 1.1, 0.9, vec2(1.0, 0.3));
    float wy = wave(pos.xz, 0.55, 0.65, 1.1, vec2(0.4, 1.0));
    float wz = wave(pos.xz, 0.85, 0.35, 1.4, vec2(-0.6, 0.8));
    float ripple = sin(length(pos.xz - uMouse * 12.0) * 1.8 - uTime * 4.0)
      * exp(-length(pos.xz - uMouse * 12.0) * 0.35) * 0.7;

    pos.y += wx + wy + wz + ripple;
    vElev = pos.y;
    gl_Position = projectionMatrix * modelViewMatrix * vec4(pos, 1.0);
  }
`;

const fragmentShader = `
  uniform float uScroll;
  varying float vElev;

  void main() {
    float h = vElev * 0.35 + 0.5 - uScroll * 0.06;
    vec3 abyss = vec3(0.008, 0.039, 0.071);
    vec3 deep  = vec3(0.016, 0.094, 0.141);
    vec3 ocean = vec3(0.031, 0.318, 0.447);
    vec3 teal  = vec3(0.024, 0.714, 0.831);
    vec3 cyan  = vec3(0.133, 0.827, 0.933);
    vec3 foam  = vec3(0.647, 0.953, 0.988);

    vec3 col = mix(abyss, deep, smoothstep(0.0, 0.35, h));
    col = mix(col, ocean, smoothstep(0.25, 0.55, h));
    col = mix(col, teal, smoothstep(0.45, 0.72, h));
    col = mix(col, cyan, smoothstep(0.62, 0.88, h));
    col = mix(col, foam, smoothstep(0.78, 1.0, h) * 0.5);
    col *= 1.0 - uScroll * 0.2;
    gl_FragColor = vec4(col, 1.0);
  }
`;

function CameraRig({ scrollRef }) {
  const { camera } = useThree();
  const scroll = useRef(0);

  useMotionValueEvent(scrollRef, "change", (v) => {
    scroll.current = v;
  });

  useFrame((state) => {
    const s = scroll.current;
    const t = state.clock.elapsedTime;
    const targetY = 3.2 + s * 3.5 + Math.sin(t * 0.2) * 0.08;
    const targetZ = 8.2 - s * 3;
    const targetX = Math.sin(t * 0.15) * 0.1 + s * 0.4;

    camera.position.x += (targetX - camera.position.x) * 0.035;
    camera.position.y += (targetY - camera.position.y) * 0.035;
    camera.position.z += (targetZ - camera.position.z) * 0.035;
    camera.lookAt(0, -1.2 + s * 1.2, 0);
  });

  return null;
}

function TsunamiMesh({ scrollRef, mouseRef }) {
  const mat = useRef();
  const mesh = useRef();
  const smoothMouse = useRef({ x: 0.5, y: 0.5 });
  const scrollVal = useRef(0);

  const uniforms = useMemo(
    () => ({
      uTime: { value: 0 },
      uScroll: { value: 0 },
      uMouse: { value: new THREE.Vector2(0.5, 0.5) },
    }),
    []
  );

  useMotionValueEvent(scrollRef, "change", (v) => {
    scrollVal.current = v;
  });

  useFrame((state) => {
    if (!mat.current || !mesh.current) return;
    mat.current.uniforms.uTime.value = state.clock.elapsedTime;
    mat.current.uniforms.uScroll.value = scrollVal.current;

    smoothMouse.current.x += (mouseRef.current.x - smoothMouse.current.x) * 0.05;
    smoothMouse.current.y += (mouseRef.current.y - smoothMouse.current.y) * 0.05;
    mat.current.uniforms.uMouse.value.set(smoothMouse.current.x, smoothMouse.current.y);

    mesh.current.rotation.x = -Math.PI / 2.75 + scrollVal.current * 0.2;
    mesh.current.position.y = -1.4 - scrollVal.current * 1.2;
  });

  return (
    <mesh ref={mesh} rotation={[-Math.PI / 2.75, 0, 0.1]} position={[0, -1.4, 0]}>
      <planeGeometry args={[40, 40, 64, 64]} />
      <shaderMaterial
        ref={mat}
        vertexShader={vertexShader}
        fragmentShader={fragmentShader}
        uniforms={uniforms}
        side={THREE.DoubleSide}
      />
    </mesh>
  );
}

export default function Ocean() {
  const { scrollYProgress } = usePageScroll();
  const mouse = useRef({ x: 0.5, y: 0.5 });

  return (
    <div className="ocean-canvas" aria-hidden="true">
      <Canvas
        camera={{ position: [0, 3.2, 8.2], fov: 48, near: 0.1, far: 100 }}
        dpr={[1, 1.5]}
        gl={{ antialias: false, powerPreference: "high-performance" }}
        frameloop="always"
        onCreated={({ gl }) => gl.setClearColor("#020a12")}
        onPointerMove={(e) => {
          mouse.current.x = (e.pointer.x + 1) / 2;
          mouse.current.y = (e.pointer.y + 1) / 2;
        }}
      >
        <fog attach="fog" args={["#020a12", 8, 26]} />
        <ambientLight intensity={0.12} />
        <directionalLight position={[5, 8, 4]} intensity={0.55} color="#67e8f9" />
        <CameraRig scrollRef={scrollYProgress} />
        <TsunamiMesh scrollRef={scrollYProgress} mouseRef={mouse} />
      </Canvas>
    </div>
  );
}
