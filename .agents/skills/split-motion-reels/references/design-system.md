# Design System Specification

Pixel-accurate design tokens, vertical layout grids, and presenter modes extracted frame-by-frame from the three inspiration reels (`Video-41639`, `Video-18340`, `Video-51469`). All coordinates below are scaled to standard full-HD vertical delivery: **1080 x 1920 px (9:16, 30 fps)**.

---

## 1. Visual Styles

### Style A: `wireframe-mascot` (Inspiration: Video 1)

High-contrast editorial wireframe aesthetic with a monochrome UI language and a single warm-colored roaming mascot.

- **Canvas Background**: Pure `#FFFFFF` (solid flat white, zero vignette).
- **Primary Ink**: `#0A0A0A` (strokes `2px-3px`, solid fills for active pills and locked cards).
- **Secondary / Muted Ink**: `#737373` (subtitles, inactive counter labels) and `#D4D4D8` (inactive pill fills, ghost wireframe lines).
- **Mascot Accent**: Terracotta orange `#D97757` with dark pixel eyes `#18181B` and subtle grounding shadow `rgba(0,0,0,0.12)`.
- **Top HUD Bar (`y: 190px - 260px`)**:
  - Left section pill: Black rounded pill (`#0A0A0A`), `border-radius: 999px`, `padding: 10px 22px`, white `8px` pulsing dot + uppercase bold label (`• SCRIPT`, `• PROOF`, `• STEP 1`, `• COMMENT`).
  - Right live counter badge: White rounded card (`border: 1.5px solid #27272A`, `border-radius: 14px`), small circular monochrome avatar icon on left + tiny uppercase label (`LINES LINKED`, `OPENINGS`, `TRIAL REELS`) + tabular bold counter (`font-variant-numeric: tabular-nums`).
- **Cards & Containers**: Crisp `#FFFFFF` fill, `2px solid #18181B` border, `border-radius: 18px`, soft offset shadow `0 12px 28px rgba(0,0,0,0.08)`.
- **Captions (`y: 1380px - 1480px`)**:
  - Container: Floating black pill (`#0A0A0A`, `border-radius: 18px`, `padding: 12px 24px`, `box-shadow: 0 14px 30px rgba(0,0,0,0.22)`).
  - Text: White bold sans (`46px`, `font-weight: 800`, `-0.02em` tracking).
  - Active spoken word: Inverted white inner pill (`background: #FFFFFF`, `color: #0A0A0A`, `border-radius: 10px`, `padding: 2px 10px`).

### Style B: `studio-saas` (Inspiration: Videos 2 & 3)

Soft Apple/Linear-inspired studio paper aesthetic with elevated floating SaaS cards, rich blue data emphasis, and clean typographic captions.

- **Canvas Background**: Radial studio paper gradient `radial-gradient(circle at 50% 35%, #FFFFFF 0%, #F5F5F2 72%, #EFEFEB 100%)`.
- **Card Surface**: `#FFFFFF`, `border: 1px solid rgba(0,0,0,0.06)`, `border-radius: 26px`, layered elevation shadow:
  `box-shadow: 0 24px 60px rgba(15, 23, 42, 0.08), 0 4px 14px rgba(15, 23, 42, 0.04)`.
- **Typography**:
  - UI & Captions: `Inter`, `Plus Jakarta Sans`, or `SF Pro Display` (`-0.025em` tracking on headlines, `tabular-nums` on all counters).
  - Editorial Card Accent Title (optional): Italic serif (`Instrument Serif` or `Newsreader`) for document headers like *Video Script*.
  - Data Source Footnote: `JetBrains Mono` or `IBM Plex Mono`, `19px`, `#9CA3AF`, centered `28px` below the card.
- **Color Palette**:
  - Primary Accent (Hero KPIs, active bars, CTA buttons): Royal Blue `#2563EB` (gradient `#3B82F6` -> `#1D4ED8`).
  - Secondary Data Tint (Soft bar fills, waffle tier 1): Sky Blue `#93C5FD` / `#BFDBFE`.
  - Semantic Block Accents (for multi-part frameworks & icon sorting):
    - Amber `#F59E0B`
    - Violet `#7C3AED`
    - Coral / Danger `#EF4444`
    - Teal `#0D9488`
    - Orange `#F97316`
  - Dark UI Surface (Phone mockups, macOS code windows, locked cards): `#111114` to `#1E1E24`.
- **Captions (`y: 970px - 1140px`)**:
  - No background box (or subtle translucent frosted pill only in `aroll-split` mode).
  - 2 lines max, centered, `52px`, `font-weight: 700`, `line-height: 1.24`.
  - Upcoming words: `#B8B8BE`.
  - Spoken words: `#18181B`.
  - Power / numeric keyword (1 per phrase): `#2563EB` (royal blue).

---

## 2. Vertical Safe Zones (1080 x 1920)

Instagram Reels, YouTube Shorts, and TikTok overlay UI chrome along the edges. Always keep essential elements inside these bounds:

- **Top Safe Margin**: `0 - 150px` (keep empty; platform status bar & header).
- **Right Action Bar Margin**: `960px - 1080px` (avoid placing numbers or labels in the bottom-right column).
- **Bottom Description Margin**: `1640px - 1920px` (avoid placing captions or key data below `y = 1620px`).

---

## 3. Five Bottom-Half Presenter Modes

Choose the mode via `<body data-mode="...">`:

| Mode | Top Animation Stage | Caption Band | Bottom Presenter Zone | Best Use Case |
| :--- | :--- | :--- | :--- | :--- |
| `aroll-split` | `y: 120px - 960px` (50% height, centered card stage) | `y: 900px - 1020px` (frosted white or black pill straddling the split seam) | `y: 960px - 1920px` (full-width A-roll video, `object-fit: cover`, `border-radius: 32px 32px 0 0` or clean divider shadow) | User drops talking-head A-roll and wants classic 50/50 split screen |
| `aroll-bubble` | `y: 140px - 960px` | `y: 980px - 1140px` (clean typographic captions) | `y: 1180px - 1540px` (`250px x 250px` circular A-roll video with `4px solid #18181B` or `#FFFFFF` ring + shadow, shifting smoothly `left / center / right` on scene cuts) | User wants A-roll while keeping the airy white studio aesthetic of Videos 2 & 3 |
| `aroll-cutout` | `y: 130px - 940px` | `y: 950px - 1100px` | `y: 1100px - 1780px` (background-removed transparent WebM presenter centered or anchored to bottom edge) | High-production creator look floating directly on the studio canvas |
| `faceless-avatar` | `y: 140px - 960px` | `y: 980px - 1140px` | `y: 1180px - 1540px` (`240px x 240px` circular illustrated avatar with 4 SVG mouth shapes synced to voiceover energy, shifting `left / center / right`) | Faceless reels matching Videos 2 & 3 |
| `faceless-mascot` | `y: 260px - 1340px` (expanded center stage + Top HUD at `190px`) | `y: 1380px - 1480px` (floating black pill) | None (roaming mascot interacts directly inside the animation stage) | Faceless reels matching Video 1 |

---

## 4. Reference Frame Index

Inspect these bundled visual references when implementing components:

- **Style A (`assets/references/contact_sheet_styleA_wireframe.png`)**:
  - `styleA_01_hook_lines.png` - 24 linked script pills + top HUD + roaming mascot
  - `styleA_02_hero_gap.png` - Hero concept stamp (`?` circle + display typography)
  - `styleA_03_brain_slider.png` - Hand-drawn brain SVG + radial glow + curiosity slider
  - `styleA_04_steps_grid.png` - Background card wall + 3 step cards with locked `#0A0A0A` card 3
  - `styleA_05_skip_risk_scan.png` - Horizontal scanline + tilted `SKIP RISK` stamps
  - `styleA_06_cta_dm_cards.png` - Auto-reply DM bubble + 3 deliverable cards (`SKILL`, `GUIDE`, `PLUGIN`)
- **Style B (`assets/references/contact_sheet_styleB_saas_script.png`)**:
  - `styleB_01_word_sort_intro.png` - Flying colored word pills sorting into structured rows + `WORDS SORTED` counter
  - `styleB_02_script_card_focus.png` - Active row spotlight dimming all other rows to `0.28` opacity
  - `styleB_03_script_all_blocks.png` - Completed color-coded framework overview
  - `styleB_04_before_after_odometer.png` - Side-by-side phone clip comparison + rolling blue odometer counter
  - `styleB_05_cta_checklist.png` - 3D blue keyword button + comment input + 3-row deliverable checklist
- **Style C (`assets/references/contact_sheet_styleC_data_story.png`)**:
  - `styleC_01_scanner_sweep.png` - Vertical blue scanner sweeping chaotic icons into a paid `$` grid
  - `styleC_02_kpi_report_card.png` - Big blue `115,000+` KPI card + `$16B+` / `1B+` sub-metrics + source footer
  - `styleC_03_bar_chart_7x.png` - 2-column animated bar chart + dashed curved `7x` multiplier arrow
  - `styleC_04_waffle_1000_dots.png` - 40x25 (1,000-dot) matrix with 2-tier color fill + legend
  - `styleC_05_mystery_3cards.png` - 3 numbered cards (`1 ?`, `2 ?`, `3 🔒`) + tilted red sticker pill
  - `styleC_06_paywall_comparison.png` - Hard paywall vs. freemium phone mockups + `5x` dark pill
  - `styleC_07_stacked_revenue_bar.png` - Horizontal proportional revenue bar (`69%` vs `3%`) + icon strip
  - `styleC_08_code_editor_x.png` - Dark macOS code snippet dimmed + bold red `✕` stamp
  - `styleC_09_cta_playbook.png` - Comment input + 2-column 8-item Playbook card with `FREE SKILL` pill
