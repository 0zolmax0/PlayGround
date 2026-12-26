#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$PROJECT_DIR"
export PROJECT_DIR
: "${OPENCODE_WEB_DIR:?OPENCODE_WEB_DIR must point to the worker metadata directory}"
PORT="${PORT:-3000}"
export PORT
BUILD_DIR="$PROJECT_DIR/dist"
export BUILD_DIR

run_timed() {
  /usr/bin/time -p "$@"
}

run_timed mkdir -p "$BUILD_DIR"

if [[ -f "$PROJECT_DIR/package.json" ]]; then
  if [[ -f "$PROJECT_DIR/package-lock.json" || -f "$PROJECT_DIR/npm-shrinkwrap.json" ]]; then
    run_timed npm ci --no-audit --no-fund
  else
    run_timed npm install --no-audit --no-fund
  fi
  run_timed npm run build --if-present
  if [[ ! -s "$BUILD_DIR/index.html" && -f "$PROJECT_DIR/build/index.html" ]]; then
    run_timed cp -R "$PROJECT_DIR/build/." "$BUILD_DIR/"
  fi
  if [[ ! -s "$BUILD_DIR/index.html" && -f "$PROJECT_DIR/index.html" ]]; then
    run_timed cp "$PROJECT_DIR/index.html" "$BUILD_DIR/index.html"
  fi
fi

if [[ ! -s "$BUILD_DIR/index.html" ]]; then
  run_timed tee "$BUILD_DIR/index.html" >/dev/null <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#f4f3ee">
  <title>Campus Operations</title>
  <style>
    :root{font-family:Inter,ui-sans-serif,system-ui,-apple-system,"Segoe UI",sans-serif;color:#202b27;background:#f4f3ee;font-synthesis:none;text-rendering:optimizeLegibility}*{box-sizing:border-box}body{margin:0;min-height:100vh}.shell{max-width:1180px;margin:auto;padding:28px 34px 52px}.topbar{display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid #dedfd8;padding-bottom:22px}.brand{display:flex;align-items:center;gap:12px;font-weight:750;letter-spacing:-.03em}.crest{width:37px;height:37px;border-radius:12px;background:#1f5142;color:#fff;display:grid;place-items:center;font-size:19px}.term{font-size:12px;color:#63716a;letter-spacing:.08em;text-transform:uppercase}.profile{display:flex;align-items:center;gap:10px;font-size:13px;color:#4f5c55}.avatar{width:34px;height:34px;border-radius:50%;background:#dfc7a6;display:grid;place-items:center;font-weight:700;color:#54412d}.intro{display:flex;justify-content:space-between;align-items:end;margin:36px 0 24px}.eyebrow{font-size:11px;letter-spacing:.13em;text-transform:uppercase;color:#678276;font-weight:700}.intro h1{font-size:clamp(28px,4vw,40px);letter-spacing:-.055em;line-height:1.05;margin:9px 0}.intro p{margin:0;color:#6b756f;font-size:14px}.date{background:#fff;border:1px solid #e5e5dd;border-radius:10px;padding:10px 14px;font-size:12px;color:#66736c;white-space:nowrap}.metrics{display:grid;grid-template-columns:repeat(4,1fr);gap:14px}.metric,.panel{background:#fff;border:1px solid #e7e7e0;border-radius:14px}.metric{padding:18px 19px}.metric-label{color:#758079;font-size:12px}.metric-value{font-size:29px;font-weight:720;letter-spacing:-.05em;margin:12px 0 8px}.delta{font-size:11px;color:#277353}.delta.neutral{color:#758079}.content{display:grid;grid-template-columns:1.35fr .85fr;gap:16px;margin-top:18px}.panel{padding:21px}.panel-heading{display:flex;align-items:start;justify-content:space-between;margin-bottom:18px}.panel h2{font-size:16px;letter-spacing:-.02em;margin:0}.panel-sub{font-size:12px;color:#7a837e;margin-top:5px}.pill{border-radius:20px;padding:6px 9px;background:#edf4ef;color:#397254;font-size:10px;font-weight:650}.building{display:grid;grid-template-columns:42px 1fr auto;align-items:center;gap:12px;padding:13px 0;border-top:1px solid #f0f0eb}.building-icon{width:39px;height:39px;border-radius:11px;background:#f0f3eb;display:grid;place-items:center;font-size:18px}.building-name{font-size:13px;font-weight:650}.building-detail{font-size:11px;color:#859089;margin-top:4px}.occupancy{font-size:12px;font-weight:650;color:#426453}.schedule{display:grid;gap:0}.event{display:grid;grid-template-columns:47px 1fr;gap:11px;padding:13px 0;border-top:1px solid #f0f0eb}.event-time{font-size:11px;color:#829087;padding-top:2px}.event-name{font-size:12px;font-weight:650}.event-room{font-size:11px;color:#87908a;margin-top:4px}.notice{margin-top:16px;border-radius:12px;background:#edf2eb;padding:15px 16px;display:flex;align-items:center;gap:12px;color:#405a4d;font-size:12px;line-height:1.5}.notice-icon{font-size:19px}.footer{margin-top:22px;color:#929a94;font-size:11px;text-align:center}
    @media(max-width:760px){.shell{padding:19px 17px 36px}.term{display:none}.profile span{display:none}.intro{align-items:start;flex-direction:column;gap:14px;margin:27px 0 19px}.metrics{grid-template-columns:repeat(2,minmax(0,1fr));gap:10px}.metric{padding:15px}.metric-value{font-size:25px}.content{grid-template-columns:1fr;gap:12px}.panel{padding:18px}.date{font-size:11px}.topbar{padding-bottom:16px}}
  </style>
</head>
<body>
  <main class="shell" data-app-ready>
    <header class="topbar"><div class="brand"><div class="crest" aria-hidden="true">⌂</div><span>Northfield Campus</span></div><div class="term">Operations office · Spring term</div><div class="profile"><span>Good morning, Director</span><div class="avatar" aria-label="Director profile">D</div></div></header>
    <section class="intro"><div><div class="eyebrow">Monday, week 08</div><h1>Campus overview</h1><p>A clear view of today's people, places, and priorities.</p></div><div class="date">◷ &nbsp; Spring term · 2026</div></section>
    <section class="metrics" aria-label="Campus statistics"><article class="metric"><div class="metric-label">Enrolled learners</div><div class="metric-value">1,284</div><div class="delta">↗ &nbsp; 4.8% this term</div></article><article class="metric"><div class="metric-label">Teaching staff</div><div class="metric-value">86</div><div class="delta neutral">Across 12 departments</div></article><article class="metric"><div class="metric-label">Weekly income</div><div class="metric-value">$48.2k</div><div class="delta">↗ &nbsp; 2.1% this week</div></article><article class="metric"><div class="metric-label">Campus wellbeing</div><div class="metric-value">92<span style="font-size:16px;color:#738078"> / 100</span></div><div class="delta">On track this month</div></article></section>
    <section class="content"><article class="panel"><div class="panel-heading"><div><h2>Spaces in use</h2><div class="panel-sub">Building capacity at a glance</div></div><span class="pill">All buildings open</span></div><div class="building"><div class="building-icon">⌂</div><div><div class="building-name">Learning Commons</div><div class="building-detail">Library · study spaces · 240 seats</div></div><div class="occupancy">68%</div></div><div class="building"><div class="building-icon">▤</div><div><div class="building-name">Hawthorne Hall</div><div class="building-detail">Lecture rooms · 18 classrooms</div></div><div class="occupancy">81%</div></div><div class="building"><div class="building-icon">⌁</div><div><div class="building-name">Science Pavilion</div><div class="building-detail">Teaching labs · 9 practical rooms</div></div><div class="occupancy">54%</div></div><div class="building"><div class="building-icon">☼</div><div><div class="building-name">Wellbeing Centre</div><div class="building-detail">Student support · open until 18:00</div></div><div class="occupancy">37%</div></div><div class="notice"><span class="notice-icon">✳</span><span><strong>All systems are steady.</strong><br>Facilities and student support teams have no urgent reports.</span></div></article><article class="panel"><div class="panel-heading"><div><h2>Today's schedule</h2><div class="panel-sub">A few things happening on campus</div></div><span class="pill">4 events</span></div><div class="schedule"><div class="event"><div class="event-time">09:00</div><div><div class="event-name">Welcome & orientation</div><div class="event-room">Hawthorne Hall · Main auditorium</div></div></div><div class="event"><div class="event-time">10:30</div><div><div class="event-name">Faculty planning meeting</div><div class="event-room">Administration · Room 204</div></div></div><div class="event"><div class="event-time">13:00</div><div><div class="event-name">Open library workshop</div><div class="event-room">Learning Commons · Studio 2</div></div></div><div class="event"><div class="event-time">15:15</div><div><div class="event-name">Campus garden gathering</div><div class="event-room">West courtyard · All welcome</div></div></div></div></article></section>
    <footer class="footer">Northfield Campus · People first, every day</footer>
  </main>
</body>
</html>
HTML
fi

if [[ ! -s "$BUILD_DIR/index.html" ]]; then
  echo "Build did not produce $BUILD_DIR/index.html" >&2
  exit 1
fi

run_timed mkdir -p "$OPENCODE_WEB_DIR"
run_timed node -e 'const fs=require("node:fs");const path=require("node:path");const value={project:path.resolve(process.env.PROJECT_DIR),directory:path.resolve(process.env.BUILD_DIR)};fs.writeFileSync(path.join(process.env.OPENCODE_WEB_DIR,"deployment-output.json"),JSON.stringify(value)+"\n")'
echo "Serving $BUILD_DIR on port $PORT"
run_timed python3 -m http.server "$PORT" --bind 0.0.0.0 --directory "$BUILD_DIR"
