<div align="center">

# 🛰️ GARUDA-ISRO // DMSP-AI
https://nafis-ece.github.io/NAFIS-ECE-PROMPT-WAR/

### Agentic AI-Powered Disaster Assessment & Emergency Response System

**Satellite + UAV data in → georeferenced detections → explainable rescue plans out.**

[![PromptWars x TechSpark](https://img.shields.io/badge/PromptWars_×_TechSpark-RIT_Chennai-00f0ff?style=for-the-badge)](#)
[![ISRO Aligned](https://img.shields.io/badge/ISRO-DMSP_Aligned-10b981?style=for-the-badge)](#-isro--space-programme-linkage)
[![Offline](https://img.shields.io/badge/Runs-100%25_Offline-f59e0b?style=for-the-badge)](#-quick-start)
[![Zero Dependencies](https://img.shields.io/badge/Dependencies-Zero-a855f7?style=for-the-badge)](#-tech-stack)
[![Accuracy](https://img.shields.io/badge/Mean_Error-≤_10_m-ef4444?style=for-the-badge)](#-georeferencing-pipeline)

<br/>

**[▶ Quick Start](#-quick-start)** · **[✨ Features](#-features)** · **[🧠 Agents](#-the-4-agent-reasoning-pipeline)** · **[📐 Georeferencing](#-georeferencing-pipeline)** · **[✅ Compliance](#-requirements-compliance-matrix)** · **[🗺️ Roadmap](#-roadmap)**

</div>


<div align="center">

### 🔴 [**Open the Live Demo →**](https://YOUR-USERNAME.github.io/YOUR-REPO/)

</div>

---

## 📌 Overview

When a cyclone, flood or earthquake strikes, the first hours decide who is rescued. Responders face fragmented data: satellite passes, drone footage and GIS maps that rarely talk to each other.

**GARUDA-ISRO** fuses them into one command-center view:

1. **Sees**: detects people, vehicles, buildings and infrastructure in optical, SAR and thermal imagery.
2. **Locates**: converts every 2D detection into real-world WGS84 coordinates using UAV GNSS, gimbal pose and camera intrinsics.
3. **Understands**: grades damage and combines it with roads, hospitals, shelters and population density to find blocked routes and safe corridors.
4. **Decides**: four collaborating AI agents produce a ranked, **explainable** emergency action plan.

> Built for the **PromptWars × TechSpark** challenge (Hack2skill × Rajalakshmi Institute of Technology, Chennai), aligned with **ISRO's Disaster Management Support Programme**.

---

## ✨ Features

| | Capability | What it does |
|---|---|---|
| 👁️ | **Multi-sensor vision engine** | Switch between **Optical RGB**, **SAR Radar** and **Thermal IR** views with live bounding boxes, classes and confidence scores. |
| ⏳ | **Multi-temporal analysis** | Before/after slider compares the pre-disaster baseline with post-disaster impact. |
| 📍 | **Precision georeferencing** | Pinhole model + radial undistortion + gimbal rotation + GNSS ray-ground intersection. |
| 🎯 | **Live accuracy benchmark** | Mean error, max error and RMSE against ground truth, with a PASS/FAIL badge for the ≤ 10 m target. |
| 🗺️ | **Interactive tactical map** | Pan, zoom, click markers. Toggle detections, roads, facilities, damage heatmap and population density. |
| 🛣️ | **Safe-route planning** | Dijkstra routing over a road graph with blocked segments to find the nearest accessible corridor. |
| 🤖 | **4-agent reasoning pipeline** | Remote Sensing → Georeferencing → Accessibility → Commander, with a streaming reasoning log. |
| 🔍 | **Explainable recommendations** | Ranked action cards show the weighted factors behind every priority zone and dispatch. |
| 🎬 | **Annotated video recording** | One-click capture of the annotated vision feed. |
| 📤 | **Structured exports** | Download detections as **RFC 7946 GeoJSON** or **CSV** (class, bbox, lat/lon/alt, timestamp). |
| 🖼️ | **Custom imagery upload** | Run the pipeline on your own aerial image. |
| 🧾 | **Evaluator compliance panel** | In-app matrix with *Jump to feature* links for every challenge requirement. |

### 🌍 Built-in disaster scenarios

| # | Scenario | Sector |
|---|---|---|
| 1 | Coastal cyclone & flood | Chennai |
| 2 | Urban earthquake & building collapse | Chamoli, Himalayan region |
| 3 | Super-cyclone & road blockage | Paradip, Odisha |

---

## 🏗️ Architecture

```mermaid
flowchart LR
    subgraph ACQ["📡 Acquisition"]
        A1["Satellite optical<br/>(EOS-04 / Cartosat class)"]
        A2["SAR radar<br/>(RISAT class)"]
        A3["UAV RGB + Thermal<br/>+ GNSS + gimbal"]
        A4["GIS layers<br/>(roads, hospitals, shelters, population)"]
    end

    subgraph PIPE["🧠 Agentic Pipeline"]
        B1["1 · Remote Sensing<br/>& CV Agent"]
        B2["2 · Georeferencing<br/>& GNSS Agent"]
        B3["3 · Geospatial<br/>Accessibility Agent"]
        B4["4 · Emergency<br/>Commander Agent"]
    end

    subgraph OUT["📦 Outputs"]
        C1["Annotated video"]
        C2["GeoJSON / CSV"]
        C3["Tactical map"]
        C4["Ranked XAI action plan"]
    end

    A1 --> B1
    A2 --> B1
    A3 --> B1
    B1 --> B2
    A3 --> B2
    B2 --> B3
    A4 --> B3
    B3 --> B4
    B1 --> C1
    B2 --> C2
    B3 --> C3
    B4 --> C4
```

## 🧠 The 4-Agent Reasoning Pipeline

```mermaid
sequenceDiagram
    participant CV as 1 · CV Agent
    participant GEO as 2 · Georeferencing Agent
    participant ACC as 3 · Accessibility Agent
    participant CMD as 4 · Commander Agent
    CV->>GEO: detections (class, bbox, confidence, damage grade)
    GEO->>ACC: WGS84 positions (lat, lon, alt) + error estimate
    ACC->>CMD: blocked roads, safe corridors, nearest facilities
    CMD-->>CMD: weigh people at risk, severity, access, capacity
    CMD->>CMD: rank actions and attach explanation
```

| Agent | Responsibility |
|---|---|
| **1 · Remote Sensing & CV** | Detects and classifies objects, grades damage (Intact / Partial / Collapsed / Blocked). |
| **2 · Georeferencing & GNSS** | Projects pixels to ground coordinates and reports positional error. |
| **3 · Geospatial Accessibility** | Overlays road graph, facilities and population to find reachable victims and safe corridors. |
| **4 · Emergency Commander** | Ranks response actions and explains *why* each one is prioritised. |

---

## 📐 Georeferencing Pipeline

Each detection's pixel centre $(u, v)$ is converted to a ground position in four steps:

1. **Normalise with intrinsics**: $x = \frac{u - c_x}{f}$, $y = \frac{v - c_y}{f}$
2. **Undistort** (Brown–Conrady radial model): $x_u = x\,(1 + k_1 r^2 + k_2 r^4)$, with $r^2 = x^2 + y^2$
3. **Rotate** the camera ray by the gimbal pitch/yaw and UAV attitude into the local ENU frame.
4. **Intersect** the ray with the ground plane from the UAV's GNSS position, then convert ENU offsets to **WGS84 latitude / longitude / altitude**.

| Camera parameter | Value used |
|---|---|
| Focal length | 24 mm (35 mm full-frame equivalent) |
| Radial distortion | k₁ = −0.042, k₂ = 0.011 |
| Gimbal pose (example) | Pitch −68.4°, Yaw 142.1° |

**Target:** mean positional error **≤ 10 m**. The benchmark card in the app computes mean, max and RMSE against ground truth for the active scenario.

---

## 🚀 Quick Start

No installs, no build step, no internet needed.

```bash
# 1. Clone
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>

# 2. Open in any modern browser
open index.html          # macOS
xdg-open index.html      # Linux
start index.html         # Windows
```

### 60-second demo script

1. Open the page and read the live KPI tiles in the hero section.
2. Click **Launch Live Analysis** and watch the four agents run in sequence.
3. Switch **Optical → SAR → Thermal** and drag the **before/after** slider.
4. Click a marker on the map to see its GNSS telemetry, error vs ground truth and safe route.
5. Toggle **Damage Heatmap** and **Population Density**.
6. Open the **Ranked Commander Action Plan** and read the explanation behind each priority.
7. Click **Download GeoJSON** or **Download CSV**.
8. Press **✓ Requirements Compliance** and use *Jump to feature* to verify every item.

---

## ☁️ Deploy to the Cloud

**GitHub Pages (recommended for submission).** The included workflow publishes the site automatically, and the deploy link opens the dashboard directly:

1. Push this repository to GitHub (`index.html` must be in the root).
2. Go to **Settings → Pages → Build and deployment → Source** and choose **GitHub Actions**.
3. Push to `main` (or run the workflow from the **Actions** tab). When it finishes, your link is `https://<username>.github.io/<repo>/`.
4. Submit that link as the deploy link.

Other hosts also work, since the site is a single static page.

**Google Cloud Run** (uses the included `Dockerfile` and `nginx.conf`):

```bash
gcloud run deploy garuda-isro --source . --region asia-south1 --allow-unauthenticated
```

**Firebase Hosting** (uses the included `firebase.json`):

```bash
firebase deploy --only hosting
```

**GitHub Pages / Netlify / Vercel:** publish the repository root. No build command is needed.

### 🤖 Built-in AI help assistant

Click **Ask GARUDA AI** (bottom-right) to explain any feature, read the live mission numbers, or operate the app ("switch to SAR", "download GeoJSON", "re-run the analysis"). It runs entirely in the browser, so it works on any cloud link without keys.

To connect an LLM, host a small backend that accepts `{question, context}` and returns `{"reply": "..."}`, then set `window.GARUDA_AI_ENDPOINT` in `index.html`. Keep API keys on the server only. If the endpoint fails, the assistant falls back to the local guide.

---

## 🧰 Tech Stack

| Layer | Choice | Why |
|---|---|---|
| UI | HTML5 + CSS3 (custom design system) | Zero dependencies, instant load |
| Logic | Vanilla JavaScript (ES6+) | Small footprint for edge and embedded browsers |
| Rendering | Canvas 2D + inline SVG | Fast annotated frames and vector maps |
| Routing | Dijkstra on a weighted road graph | Deterministic, explainable paths |
| Export | RFC 7946 GeoJSON, CSV | Plugs into GIS tools and Bhuvan-style layers |
| Recording | MediaRecorder API on canvas stream | Annotated video without a server |

---

## 📤 Export Format

**GeoJSON** (one Point feature per detection):

```json
{
  "type": "Feature",
  "geometry": { "type": "Point", "coordinates": [80.2534, 13.0067, 6.2] },
  "properties": {
    "id": "DET-CH-01",
    "class": "Person",
    "grade": "Stranded",
    "bbox": [120, 86, 20, 26],
    "confidence": 0.96,
    "timestamp": "2026-12-01T10:48:09Z"
  }
}
```

> Illustrative record. Actual values come from the selected scenario.

**CSV columns:** `id, class, grade, bbox, latitude, longitude, altitude, confidence, timestamp`

---

## ✅ Requirements Compliance Matrix

| # | Challenge requirement | Where to see it | Status |
|---|---|---|---|
| 1 | Working edge-optimised prototype | Single offline file, vanilla JS | ✅ |
| 2 | Detect people, vehicles, buildings, affected areas | Panel A: vision engine | ✅ |
| 3 | Multi-time and multi-source data | Before/after slider; Optical / SAR / Thermal | ✅ |
| 4 | Georeferencing with GNSS, orientation, intrinsics | Panel B: telemetry card | ✅ |
| 5 | Damage and affected-area analysis | Damage grades, heatmap layer | ✅ |
| 6 | Combine imagery with roads, population, facilities | Map layer toggles, Dijkstra routing | ✅ |
| 7 | Agentic AI prioritisation and planning | Panel C: 4-agent pipeline | ✅ |
| 8 | Onboard video analytics and annotated video | Record Annotated Video | ✅ |
| 9 | GeoJSON / CSV detection records | Bottom bar exports | ✅ |
| 10 | Explainable recommendations | Ranked XAI action cards | ✅ |
| 11 | Mean positional error ≤ 10 m | Accuracy Benchmark card | ✅ |

---

## 🛰️ ISRO & Space Programme Linkage

| ISRO asset | How GARUDA-ISRO uses it |
|---|---|
| **Optical EO (EOS-04 / Cartosat class)** | Pre/post-disaster high-resolution baselines for structural damage and inundation. |
| **SAR (RISAT class)** | All-weather, day/night imaging. Flat floodwater appears dark, structures appear bright. |
| **Hyperspectral (future)** | Slot reserved in the sensor tabs for material and vegetation analysis. |
| **Bhuvan / NDEM layers** | GeoJSON output is designed to drop into GIS disaster layers. |
| **NDRF / SDMA dispatch** | Action cards are phrased as deployable tasks for response teams. |

---

## 🔬 Scope & Honesty Note

This repository is a **hackathon prototype**. To be transparent about what it is:

- Detections, ground-truth offsets and GIS layers for the three scenarios are **pre-seeded** so the whole pipeline can be demonstrated offline and reproducibly.
- The edge telemetry badge (FPS and latency) and the `YOLOv8-Edge` label represent the **target deployment profile**. A trained detector is not bundled.
- The georeferencing maths, Dijkstra routing, agent orchestration, exports, recording and map interactions are **implemented and running** in the page.

The structure makes the swap-in points explicit (see the roadmap).

---

## 🗺️ Roadmap

- [ ] Plug in a quantised **YOLOv8 / ONNX Runtime Web** detector for real inference
- [ ] Ingest real **UAV SRT / EXIF telemetry** for per-frame georeferencing
- [ ] Load real **GeoTIFF** satellite tiles and **OSM / Bhuvan** road networks
- [ ] SAR **change-detection** for automated flood-extent mapping
- [ ] **LLM-backed** Commander agent with tool calling
- [ ] **Multi-UAV** swarm tasking and coverage planning
- [ ] Offline **PWA** packaging for field tablets

---

## 📁 Repository Structure

```text
.
├── index.html     # Complete application: UI, engine, agents, exports, AI assistant
├── .github/workflows/pages.yml  # Auto-deploy to GitHub Pages
├── Dockerfile     # Cloud Run / container deploy
├── nginx.conf     # Serves index.html on $PORT
├── firebase.json  # Firebase Hosting config
└── README.md      # You are here
```

---

## 👤 Author

**SHEIK MOHAMMED NAFIS P S**
Built for **PromptWars × TechSpark**, hosted on Hack2skill with **Rajalakshmi Institute of Technology (RIT Chennai)**.

---

<div align="center">

**If this project helped you, consider giving it a ⭐**

*Faster understanding. Smarter priorities. More lives reached in time.*

</div>
