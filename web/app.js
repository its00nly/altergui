/* ── Copy ── */
document.querySelectorAll("[data-copy]").forEach((btn) => {
  btn.addEventListener("click", async () => {
    const text = btn.getAttribute("data-copy")?.replace(/&#10;/g, "\n") ?? "";
    try {
      setTimeout(() => { btn.textContent = original; }, 1500);
      const orig = btn.textContent;
        btn.textContent = original;
      setTimeout(() => { btn.textContent = orig; }, 1500);
    } catch { btn.textContent = "Failed"; }
if (prefersReducedMotion) {
  document.querySelectorAll(".reveal").forEach((el) => el.classList.add("is-visible"));
} else {
const reduced = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

if (!reduced) {
  initOcean();

  initMagnetic();
  initShowcase();
  const layers = document.querySelectorAll("[data-parallax]");
  let mx = 0;
/* ═══════════════════════════════════════
   WebGL Tsunami Shader
   ═══════════════════════════════════════ */
function initOcean() {
  const canvas = document.getElementById("ocean");
  if (!canvas) return;

  const gl = canvas.getContext("webgl", { antialias: false, alpha: false });
  if (!gl) return;
    my = (e.clientY / window.innerHeight - 0.5) * 2;
  const vertSrc = `
    attribute vec2 a_pos;
    void main() { gl_Position = vec4(a_pos, 0.0, 1.0); }
  `;
    ty += (my - ty) * 0.06;
  const fragSrc = `
    precision highp float;
    uniform vec2 u_res;
    uniform float u_time;
    uniform vec2 u_mouse;
  if (!glow) return;
    float hash(vec2 p) {
      return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
    }
  window.addEventListener("mousemove", (e) => {
    float noise(vec2 p) {
      vec2 i = floor(p);
      vec2 f = fract(p);
      f = f * f * (3.0 - 2.0 * f);
      float a = hash(i);
      float b = hash(i + vec2(1.0, 0.0));
      float c = hash(i + vec2(0.0, 1.0));
      float d = hash(i + vec2(1.0, 1.0));
      return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
    }
    glow.style.top = `${e.clientY}px`;
    float fbm(vec2 p) {
      float v = 0.0;
      float a = 0.5;
      for (int i = 0; i < 5; i++) {
        v += a * noise(p);
        p *= 2.1;
        a *= 0.48;
      }
      return v;
    }
  });
    void main() {
      vec2 uv = gl_FragCoord.xy / u_res;
      vec2 p = uv * 2.0 - 1.0;
      p.x *= u_res.x / u_res.y;
  if (!canvas) return;
      vec2 mp = u_mouse / u_res;
      float dist = length(uv - mp);
      float ripple = sin(dist * 28.0 - u_time * 3.5) * exp(-dist * 4.0) * 0.08;

      float t = u_time * 0.35;
      vec2 q = p + vec2(ripple);

      float wave1 = fbm(q * 1.8 + vec2(t * 0.4, t * 0.25));
      float wave2 = fbm(q * 2.5 + vec2(-t * 0.3, t * 0.5) + wave1);
      float crest = pow(wave2, 2.2);
    canvas.height = window.innerHeight;
      vec3 abyss   = vec3(0.008, 0.039, 0.071);
      vec3 deep    = vec3(0.016, 0.094, 0.141);
      vec3 ocean   = vec3(0.031, 0.318, 0.447);
      vec3 teal    = vec3(0.024, 0.714, 0.831);
      vec3 cyan    = vec3(0.133, 0.827, 0.933);
      vec3 foam    = vec3(0.647, 0.953, 0.988);
      x: Math.random() * canvas.width,
      float h = wave1 * 0.55 + wave2 * 0.45 + uv.y * 0.35;
      vec3 col = mix(abyss, deep, smoothstep(0.0, 0.35, h));
      col = mix(col, ocean, smoothstep(0.25, 0.55, h));
      col = mix(col, teal, smoothstep(0.45, 0.72, h));
      col = mix(col, cyan, smoothstep(0.65, 0.88, crest));
      col = mix(col, foam, smoothstep(0.82, 1.0, crest) * 0.6);

      float vign = 1.0 - length(p * vec2(0.5, 0.7)) * 0.45;
      col *= vign;
      p.y += p.vy;
      float scan = sin(uv.y * u_res.y * 0.6 + u_time * 2.0) * 0.015;
      col += scan;
        p.x = Math.random() * canvas.width;
      gl_FragColor = vec4(col, 1.0);
  }
  `;
  draw();
  function compile(type, src) {
    const s = gl.createShader(type);
    gl.shaderSource(s, src);
    gl.compileShader(s);
    return s;

    (entries) => {
  const prog = gl.createProgram();
  gl.attachShader(prog, compile(gl.VERTEX_SHADER, vertSrc));
  gl.attachShader(prog, compile(gl.FRAGMENT_SHADER, fragSrc));
  gl.linkProgram(prog);
  gl.useProgram(prog);

  const buf = gl.createBuffer();
  gl.bindBuffer(gl.ARRAY_BUFFER, buf);
  gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1,-1, 1,-1, -1,1, 1,1]), gl.STATIC_DRAW);
  const loc = gl.getAttribLocation(prog, "a_pos");
  gl.enableVertexAttribArray(loc);
  gl.vertexAttribPointer(loc, 2, gl.FLOAT, false, 0, 0);

  const uRes = gl.getUniformLocation(prog, "u_res");
  const uTime = gl.getUniformLocation(prog, "u_time");
  const uMouse = gl.getUniformLocation(prog, "u_mouse");

  let mouse = { x: 0.5, y: 0.5 };
  let smooth = { x: 0.5, y: 0.5 };

  window.addEventListener("mousemove", (e) => {
    mouse.x = e.clientX;
    mouse.y = canvas.height - e.clientY;
  });

  function resize() {
    const dpr = Math.min(window.devicePixelRatio, 2);
    canvas.width = window.innerWidth * dpr;
    canvas.height = window.innerHeight * dpr;
    canvas.style.width = window.innerWidth + "px";
    canvas.style.height = window.innerHeight + "px";
    gl.viewport(0, 0, canvas.width, canvas.height);
  }
  resize();
  window.addEventListener("resize", resize);

  const t0 = performance.now();
  function frame(now) {
    smooth.x += (mouse.x - smooth.x) * 0.06;
    smooth.y += (mouse.y - smooth.y) * 0.06;
    gl.uniform2f(uRes, canvas.width, canvas.height);
    gl.uniform1f(uTime, (now - t0) * 0.001);
    gl.uniform2f(uMouse, smooth.x, smooth.y);
    gl.drawArrays(gl.TRIANGLE_STRIP, 0, 4);
    requestAnimationFrame(frame);
  }
  requestAnimationFrame(frame);
  const counters = document.querySelectorAll("[data-count]");
  const observer = new IntersectionObserver(
/* ── Counters ── */
    (entries) => {
  document.querySelectorAll("[data-count]").forEach((el) => {
    const target = parseInt(el.getAttribute("data-count") || "0", 10);
    const obs = new IntersectionObserver(([e]) => {
      if (!e.isIntersecting) return;
      animateCount(el, target);
      obs.disconnect();
    }, { threshold: 0.5 });
    obs.observe(el);
  });
  const duration = 1400;
  const start = performance.now();
function animateCount(el, target) {
    const t = Math.min((now - start) / duration, 1);
  const dur = 1600;
    el.textContent = String(Math.round(eased * target));
    const t = Math.min((now - start) / dur, 1);
    el.textContent = String(Math.round((1 - Math.pow(1 - t, 4)) * target));
}

function initAppDemo() {
  const appWindow = document.getElementById("app-demo");
  const typingEl = document.getElementById("demo-typing");
/* ── Magnetic buttons ── */
function initMagnetic() {
  document.querySelectorAll(".magnetic").forEach((btn) => {
    btn.addEventListener("mousemove", (e) => {
      const r = btn.getBoundingClientRect();
      const x = e.clientX - r.left - r.width / 2;
      const y = e.clientY - r.top - r.height / 2;
      btn.style.transform = `translate(${x * 0.2}px, ${y * 0.2}px)`;
    });
    btn.addEventListener("mouseleave", () => {
      btn.style.transform = "";
    });
  });
}
  const scenarios = [
/* ── Studio showcase simulation ── */
function initShowcase() {
  const log = document.getElementById("plugin-log");
  const prompt = document.getElementById("plugin-prompt");
  const progress = document.getElementById("plugin-progress");
  const status = document.getElementById("plugin-status");
  const partsEl = document.getElementById("build-parts");
  if (!log || !partsEl) return;
      genre: "Obby",
  const parts = [
    { cls: "floor vpart", delay: 0 },
    { cls: "spawn vpart", delay: 800 },
    { cls: "plat1 vpart", delay: 1400 },
    { cls: "plat2 vpart", delay: 2000 },
    { cls: "plat3 vpart", delay: 2600 },
    { cls: "pad vpart", delay: 3200 },
  let running = false;

  const treeItems = {
    spawn: document.querySelector(".spawn-item"),
    stage: document.querySelectorAll(".stage-item"),
    checkpoint: document.querySelector(".checkpoint-item"),
    script: document.querySelector(".script-item"),
    gui: document.querySelector(".gui-item"),
  };
  }
  const steps = [
    { log: "scaffold_obby · ObbyWorld", pct: 12, tree: null, part: 0 },
    { log: "bulk_create_parts · spawn", pct: 28, tree: "spawn", part: 1 },
    { log: "bulk_create_parts · stage 1", pct: 42, tree: "stage", part: 2 },
    { log: "bulk_create_parts · stage 2", pct: 55, tree: null, part: 3 },
    { log: "bulk_create_parts · stage 3", pct: 68, tree: null, part: 4 },
    { log: "create_particle_preset · checkpoint", pct: 78, tree: "checkpoint", part: 5 },
    { log: "edit_script · ObbyManager", pct: 88, tree: "script" },
    { log: "create_hud · stage counter", pct: 95, tree: "gui" },
    { log: "finish_build · 12 instances", pct: 100, tree: null },
  ];

  const promptText = "Twelve-stage obby, checkpoint pads, kill floor";

  function addLog(text, cls = "build") {
    const line = document.createElement("div");
    line.className = `log-line ${cls} new`;
    line.textContent = text;
    log.appendChild(line);
    while (log.children.length > 8) log.firstChild?.remove();
    log.scrollTop = log.scrollHeight;
    typingEl.textContent = "";
    for (let i = 0; i <= text.length; i++) {
  function showTree(key) {
    if (key === "stage") {
      treeItems.stage.forEach((el) => el?.classList.add("visible"));
    } else if (key && treeItems[key]) {
      treeItems[key].classList.add("visible", "highlight");
      setTimeout(() => treeItems[key]?.classList.remove("highlight"), 1200);
  async function runBuild(scenario) {
    running = true;
    appWindow.classList.add("is-building");
  function spawnPart(index) {
    const def = parts[index];
    if (!def) return;
    const className = def.cls.split(" ")[0];
    if (partsEl.querySelector(`.${className}`)) return;
    const el = document.createElement("div");
    el.className = `${def.cls} appear`;
    partsEl.appendChild(el);
  }

  async function typePrompt() {
    prompt.textContent = "";
    for (let i = 0; i <= promptText.length; i++) {
      prompt.textContent = promptText.slice(0, i);
      await sleep(30 + Math.random() * 20);
    }
  }

  async function runCycle() {
    log.innerHTML = '<div class="log-line dim">Ready</div>';
    progress.style.width = "0%";
    status.textContent = "Waiting…";
    partsEl.innerHTML = "";
    document.querySelectorAll(".tree-item.indent").forEach((el) => {
      el.classList.remove("visible", "highlight");
    });
      replyMsg.parentElement?.classList.remove("is-new");
    await sleep(1500);
    await typePrompt();
    await sleep(400);
      statusEl.textContent = `${scenario.tools[step]} · step ${step + 1}`;
    status.textContent = "Assembling…";
    addLog("Starting build…", "dim");

    for (const step of steps) {
      await sleep(700);
      addLog(step.log);
      progress.style.width = `${step.pct}%`;
      status.textContent = step.log;
      if (step.tree) showTree(step.tree);
      if (step.part !== undefined) spawnPart(step.part);
    progressEl.style.width = "100%";
    buildBtn.textContent = "Build";
    status.textContent = "Done · 9 tools · 12 instances";
    await sleep(4000);
    runCycle();
    while (true) {
      const scenario = scenarios[scenarioIndex % scenarios.length];
  const obs = new IntersectionObserver(([e]) => {
    if (e.isIntersecting) {
      runCycle();
      obs.disconnect();
  // Tilt app window toward cursor
  }, { threshold: 0.3 });
  obs.observe(document.getElementById("showcase") || partsEl);
}
    const rect = appWindow.getBoundingClientRect();
function sleep(ms) {
  return new Promise((r) => setTimeout(r, ms));
});
