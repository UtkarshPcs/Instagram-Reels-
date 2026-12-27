# Motion Grammar and Scene Archetypes

Every high-retention reel in this format obeys one rule: **the screen never sits still for more than 1.5 seconds**, yet motion stays crisp, tactile, and spring-snapped rather than floaty or chaotic.

---

## 1. Core GSAP Motion Physics

Use these exact easing curves across all scenes so the video feels like a cohesive studio product:

- **Card / Pill Enter (Snappy Spring)**: `ease: "back.out(1.4)"`, duration `0.38s`, from `{ y: 28, scale: 0.94, opacity: 0 }`.
- **Card Exit (Clean Lift)**: `ease: "power3.in"`, duration `0.24s`, to `{ y: -20, scale: 0.96, opacity: 0 }`.
- **Data Bar / Progress Fill**: `ease: "power3.out"`, duration `0.65s`.
- **Number / Odometer Count-Up**: `ease: "power2.out"`, duration `0.75s` using GSAP `snap: { innerText: 1 }` and `toLocaleString()`.
- **Stamp / Badge Slam (`SKIP RISK`, `✕`, red sticker)**: `ease: "back.out(2.2)"`, duration `0.28s`, from `{ scale: 1.8, opacity: 0, rotation: -12 }`.
- **Avatar / PiP Position Shift**: `ease: "power3.inOut"`, duration `0.55s`, alternating `x: -240` (left), `0` (center), `+240` (right) on major scene transitions to maintain visual novelty without distracting from the top stage.
- **Mascot Roaming Hop (Style A)**: Quick parabolic arc (`y: -26` yoyo with `ease: "sine.out"`) synchronized to each UI state change.

---

## 2. The 14 Signature Scene Archetypes

Select 5 to 8 distinct archetypes per 40-60s reel. Never repeat the same archetype back-to-back.

### 1. Chaos-to-Order Sort (Opening Hook)
- **Visual**: 80-150 small colored pills or app icons scattered randomly across the stage. Within `0.0s - 1.8s`, they snap rapidly into clean rows or a grid while a top counter pill ticks upward (`WORDS SORTED 221`).
- **Best for**: Opening 2 seconds to create an instant visual pattern interrupt.

### 2. Vertical Scanner Sweep (Opening Hook / Filter)
- **Visual**: A glowing vertical blue light bar (`linear-gradient(90deg, transparent, rgba(59,130,246,0.35), #3B82F6)`) sweeps left-to-right across a cluttered grid. Behind the bar, grayed-out noise stays muted while winning items light up in royal blue (`$`, `✓`, or icon highlight).
- **Best for**: Filtering stats ("Out of 1,000 startups, only 35...") or Myth vs. Reality openers.

### 3. Connected Flow / Script Rows (Style A)
- **Visual**: 2 columns of numbered rounded pills (`1` to `24`). An SVG `<path>` draws continuously from row to row (`stroke-dashoffset` animation) while the top HUD counter increments in lockstep.
- **Best for**: Systems, script frameworks, multi-step chains, or workflows.

### 4. Row Spotlight Focus Card (Style B)
- **Visual**: A structured multi-row SaaS card (e.g., `Hook`, `Lock-in zone`, `Body block 1`). As the narrator names each item, that row gets a light blue tint (`#EFF6FF`) and `1.5px solid #3B82F6` outline while all other rows smoothly dim to `opacity: 0.28`.
- **Best for**: Walking through a framework, checklist, or step-by-step recipe.

### 5. Hero Concept Stamp
- **Visual**: Bold circular icon (`140px`) + uppercase display headline + highlighted inverted keyword pill + light subtitle. Floating faint background symbols (`?`, `%`, `$`) drift subtly.
- **Best for**: Naming a core concept ("THE CURIOSITY GAP", "THE 3-SECOND RULE").

### 6. Report KPI Card + Micro-Grid
- **Visual**: Elevated white card with uppercase category header, report title, decorative pixel/dot matrix in top-right corner, huge rolling blue KPI (`115,000+`), 2 secondary stat columns separated by a thin hairline, and a monospace source citation underneath.
- **Best for**: Anchoring credibility early in the Lock-In Zone.

### 7. Two-Column Growth Bar Chart + Curved Multiplier
- **Visual**: Baseline pale-blue bar (`~2,000`) on left, tall gradient-blue bar (`14,700+`) growing on right, connected by an animated dashed SVG arc with a black pill badge (`7x`) popping in at the midpoint.
- **Best for**: Before/after scale, growth trends, or dramatic contrasts.

### 8. 1,000-Dot Waffle Matrix
- **Visual**: `40 x 25` grid of `6px` circles (`gap: 5px`). First wave fills `N%` in sky blue (`#93C5FD`) with a ticking legend; second wave fills the elite subset (`M%`) in deep royal blue (`#2563EB`).
- **Best for**: Making small percentages viscerally obvious ("Only 17% hit $1K, and just 4.6% hit $10K").

### 9. Mystery 3-Card Teaser (Mid-Reel Re-Hook)
- **Visual**: Three vertical cards side-by-side: `1 ?`, `2 ?`, and a dark locked card `3 🔒`. Half a second later, a tilted red or black sticker pill slams across card 3 (`nobody wants to hear it` / `the one people skip`).
- **Best for**: Re-hooking viewers around the 15-22s mark to hold retention through the end.

### 10. Mechanism Diagram + Interactive Slider
- **Visual**: Minimalist vector diagram (e.g., brain outline, funnel, battery, speedometer) paired with a horizontal track + sliding thumb. As the thumb slides right, a radial glow or meter intensifies smoothly.
- **Best for**: Explaining psychology, cause-and-effect, or "the more X, the more Y".

### 11. Side-by-Side Comparison + Multiplier Pill
- **Visual**: Two phone frames or mini cards side-by-side (`Option A` vs `Option B`). Left metric appears in neutral gray (`≈ 300 views` or `2.1%`), right metric rolls up in bold blue (`34,451 views` or `10.7%`), and a dark pill (`5x`) pops onto the center arrow.
- **Best for**: A/B tests, case studies, and concrete proof.

### 12. Stacked Proportional Bar
- **Visual**: Single wide rounded horizontal bar (`height: 76px`, `border-radius: 16px`) split into color-coded segments (`69%` blue, gray middle, `3%` orange) with downward pointer callout and large bold percentages below.
- **Best for**: Market share, time allocation, or Pareto (80/20) breakdowns.

### 13. Audit Scanline / Myth-Buster Stamp
- **Visual**: Either a horizontal scanline sweeping down a document and stamping rotated `SKIP RISK` badges on flagged lines, OR a dark macOS code/UI window that dims to `45%` opacity as a crisp red `✕` stamps dead center.
- **Best for**: Calling out mistakes, busting myths, or showing AI auditing a draft.

### 14. Comment-to-DM Deliverable CTA (Closing 5-8s)
- **Visual**: A glossy 3D blue keyword button (e.g., `SCRIPT`) or comment input bar where the keyword types out character-by-character, followed by a clean card listing 2-3 deliverable tiles (`SKILL`, `GUIDE`, `PLUGIN`) or a compact numbered checklist (`1-8`).
- **Best for**: High-converting ManyChat / comment-keyword CTAs.

---

## 3. Sound Design (SFX) Choreography

Pair visual micro-events with clean, dry UI sound effects mixed `-14 dB` to `-18 dB` below voiceover:

- **Word sort / dot matrix fill**: Rapid soft mechanical marimba or keyboard clicks (`ticks-rapid.wav`).
- **Scanner sweep**: Soft airy synth sweep (`whoosh-clean.wav`).
- **Card pop-in / focus switch**: Crisp subtle pop (`pop-ui.wav`).
- **Mystery lock / stamp slam**: Tight percussive thud or click-lock (`lock-click.wav` / `stamp-thud.wav`).
- **Odometer / big stat reveal**: Gentle upward chime (`ding-soft.wav`).
- **Comment typing**: 4-6 crisp keystrokes (`key-tap.wav`) + soft send blip.

Always master the final combined mix (voiceover + SFX + optional ultra-low lo-fi/ambient bed at `-26 dB`) to **-14 LUFS** with **-1.5 dBTP** true peak ceiling.
