# Copyright (c) 2025 Devin B. Royal. All Rights Reserved.
#
# ENTERPRISE-OS(TM) x DUKE(a) "GOD CONSOLE" BUILD SYSTEM
#
# This Makefile is the authoritative build orchestrator. It does not
# compile traditional code; it engineers the logical and visual
# fabric of the Enterprise-OS(TM) cockpit directly into static
# deployable assets.
#
# Targets:
#   all:           Build the complete dashboard.
#   build:         Generate all HTML, CSS, and JS assets.
#   serve:         Build and serve the dashboard on port 8080.
#   clean:         Vaporize all generated assets.
#

# --- Configuration ---
SHELL := /bin/bash
TARGET_DIR := enterprise-os-dashboard
HTML_FILE := $(TARGET_DIR)/index.html
CSS_FILE := $(TARGET_DIR)/styles.css
JS_FILE := $(TARGET_DIR)/dashboard.js
PORT := 8080

# --- Primary Targets ---

.PHONY: all
all: build
	@echo "[ENTERPRISE-OS] God Console build complete. Artifacts are in $(TARGET_DIR)/"

.PHONY: build
build: $(HTML_FILE) $(CSS_FILE) $(JS_FILE)

.PHONY: serve
serve: build
	@echo "[ENTERPRISE-OS] Serving God Console at http://localhost:$(PORT)"
	@python3 -m http.server $(PORT) --directory $(TARGET_DIR)

.PHONY: clean
clean:
	@echo "[ENTERPRISE-OS] Vaporizing generated assets..."
	@rm -rf $(TARGET_DIR)

# --- Asset Generation ---

# Creates the target directory
$(TARGET_DIR):
	@mkdir -p $(TARGET_DIR)

# HTML File Generation
$(HTML_FILE): $(TARGET_DIR)
	@echo "[DUKE] Engineering DOM structure -> $(HTML_FILE)"
	@printf '%s\n' \
'<!-- Copyright (c) 2025 Devin B. Royal. All Rights Reserved. -->' \
'<!DOCTYPE html>' \
'<html lang="en">' \
'<head>' \
'    <meta charset="UTF-8">' \
'    <meta name="viewport" content="width=device-width, initial-scale=1.0">' \
'    <title>Enterprise-OS™ God Console</title>' \
'    <link rel="stylesheet" href="styles.css">' \
'    <script src="dashboard.js" defer></script>' \
'</head>' \
'<body>' \
'    <!-- TOP SYSTEM BAR -->' \
'    <nav id="top-bar">' \
'        <div class="top-left">' \
'            <div class="logo-title">Enterprise-OS™ <span class="version">v3.0</span></div>' \
'            <div class="mode-toggles">' \
'                <button id="mode-safe" class="mode-toggle active" data-mode="safe">SAFE MODE</button>' \
'                <button id="mode-ops" class="mode-toggle" data-mode="ops">OPS MODE</button>' \
'                <button id="mode-god" class="mode-toggle" data-mode="god">GOD MODE</button>' \
'            </div>' \
'        </div>' \
'        <div class="top-center">' \
'            <div class="status-chip" id="status-cicd">CI/CD: <span class="value">INITIALIZING...</span></div>' \
'            <div class="status-chip" id="status-security">Security: <span class="value">SCANNING...</span></div>' \
'            <div class="status-chip" id="status-infra">Infra: <span class="value">SYNCING...</span></div>' \
'            <div class="status-chip compliance-badges">' \
'                <span>PCI</span><span>HIPAA</span><span>SOX</span><span>FedRAMP</span>' \
'            </div>' \
'        </div>' \
'        <div class="top-right">' \
'            <div class="user-info">' \
'                CTO: DEVIN B. ROYAL' \
'            </div>' \
'            <div class="clock">' \
'                <span id="time-utc">--:--:--</span> UTC' \
'                <span id="time-local">--:--:--</span> LOCAL' \
'            </div>' \
'            <div class="command-palette">' \
'                <span>⌘K</span>' \
'            </div>' \
'            <div class="qaos-core-status">' \
'                <span>DUKEªٱ QAOS CORE: ONLINE</span>' \
'                <div classs="pulsing-ring"></div>' \
'            </div>' \
'        </div>' \
'    </nav>' \
'' \
'    <!-- MAIN COCKPIT LAYOUT -->' \
'    <main id="cockpit">' \
'        <!-- LEFT PANELS: CI/CD & INFRA -->' \
'        <aside id="left-panels">' \
'            <div class="panel" id="ci-panel">' \
'                <div class="panel-header">CI/CD PIPELINES</div>' \
'                <div class="panel-content" id="ci-pipeline-list">' \
'                    <!-- JS will populate this -->' \
'                </div>' \
'            </div>' \
'            <div class="panel" id="infra-panel">' \
'                <div class="panel-header">INFRA & CONFIG</div>' \
'                <div class="panel-content">' \
'                    <div class="infra-section">' \
'                        <div class="infra-header">Terraform Environments</div>' \
'                        <div class="tf-env"><span class="env-name">dev</span><span class="status-dot green"></span>NO DRIFT</div>' \
'                        <div class="tf-env"><span class="env-name">stage</span><span class="status-dot green"></span>NO DRIFT</div>' \
'                        <div class="tf-env"><span class="env-name">prod</span><span class="status-dot red"></span>DRIFT DETECTED</div>' \
'                    </div>' \
'                    <div class="infra-section">' \
'                        <div class="infra-header">Ansible Runs</div>' \
'                        <div class="ansible-summary">OK: 120, CHANGED: 8, FAILED: 0</div>' \
'                    </div>' \
'                    <div class="infra-section">' \
'                        <div class="infra-header">Infra Status</div>' \
'                        <div class="infra-status">GCP: 3 clusters • 9 namespaces</div>' \
'                        <div class="infra-status">AWS: 8 accounts • 4 regions</div>' \
'                        <div class="infra-status">Azure: 2 subscriptions • 5 groups</div>' \
'                    </div>' \
'                </div>' \
'            </div>' \
'        </aside>' \
'' \
'        <!-- CENTRAL ORCHESTRATION CORE -->' \
'        <section id="central-core">' \
'            <div class="core-graph">' \
'                <div class="core-node-center" id="node-root">' \
'                    <div class="hex-inner">' \
'                        <div>DUKEªٱ</div>' \
'                        <span>ROOT ORCHESTRATOR</span>' \
'                    </div>' \
'                </div>' \
'                <!-- 8 Nodes will be positioned by JS/CSS -->' \
'                <div class="core-node" id="node-chimera" data-id="chimera">' \
'                    <div class="hex-inner">CHIMERA™</div>' \
'                </div>' \
'                <div class="core-node" id="node-aegis" data-id="aegis">' \
'                    <div class="hex-inner">AEGIS™</div>' \
'                </div>' \
'                <div class="core-node" id="node-sentry" data-id="sentry">' \
'                    <div class="hex-inner">SENTRY™</div>' \
'                </div>' \
'                <div class="core-node" id="node-veritas" data-id="veritas">' \
'                    <div class="hex-inner">VERITAS™</div>' \
'                </div>' \
'                <div class="core-node" id="node-synergy" data-id="synergy">' \
'                    <div class="hex-inner">SYNERGY™</div>' \
'                </div>' \
'                <div class="core-node" id="node-clarity" data-id="clarity">' \
'                    <div class="hex-inner">CLARITY™</div>' \
'                </div>' \
'                <div class="core-node" id="node-orchard" data-id="orchard">' \
'                    <div class="hex-inner">ORCHARD™</div>' \
'                </div>' \
'                <div class="core-node" id="node-connect" data-id="connect">' \
'                    <div class="hex-inner">CONNECT™</div>' \
'                </div>' \
'            </div>' \
'            <div id="tooltip" class="tooltip"></div>' \
'            <div id="chimera-banners" class="chimera-focus">' \
'                <div class="banner-main">Chimera™: GCP + Kubernetes Internal Developer Platform (IDP)</div>' \
'                <div class="banner-sub">Governance, SBOM, and policy orchestrated by DUKEªٱ.</div>' \
'                <div class="banner-cta">' \
'                    <a href="/chimera/docs">View Chimera Docs</a>' \
'                    <a href="/chimera/install">Install Chimera CLI</a>' \
'                    <a href="/chimera/license">Request Enterprise License</a>' \
'                </div>' \
'            </div>' \
'        </section>' \
'' \
'        <!-- RIGHT DETAIL PANEL -->' \
'        <aside id="right-panel" class="panel">' \
'            <div class="panel-header" id="detail-header">PROJECT DETAIL</div>' \
'            <div class="panel-content" id="detail-content">' \
'                <div id="detail-placeholder">Click a node to view details</div>' \
'                <!-- JS will populate this template -->' \
'                <template id="detail-template">' \
'                    <div class="detail-tags" id="detail-tags"></div>' \
'                    <div class="detail-section">' \
'                        <div class="detail-header">Build & Deploy</div>' \
'                        <div id="detail-build-status"></div>' \
'                        <div class="make-targets" id="detail-make-targets"></div>' \
'                        <button class="cta-button" id="detail-pipeline-button">View Pipeline</button>' \
'                    </div>' \
'                    <div class="detail-section">' \
'                        <div class="detail-header">Security & Compliance</div>' \
'                        <div id="detail-last-scan"></div>' \
'                        <a href="#" id="detail-sbom-link">View Latest SBOM (CycloneDX)</a>' \
'                        <a href="#" id="detail-sarif-link">View SARIF Report</a>' \
'                    </div>' \
'                    <div class="detail-section">' \
'                        <div class="detail-header">Runtime</div>' \
'                        <div id="detail-runtime-targets"></div>' \
'                        <div id="detail-last-deploy"></div>' \
'                        <div class="health-indicators" id="detail-health"></div>' \
'                    </div>' \
'                </template>' \
'            </div>' \
'        </aside>' \
'    </main>' \
'' \
'    <!-- BOTTOM STRIP: TERMINAL & EVENT STREAM -->' \
'    <footer id="bottom-strip">' \
'        <div class="panel" id="event-stream-panel">' \
'            <div class="panel-header">EVENT STREAM / TIMELINE</div>' \
'            <div class="panel-content" id="event-stream">' \
'                <!-- JS will populate this -->' \
'            </div>' \
'        </div>' \
'        <div class="panel" id="console-panel">' \
'            <div class="panel-header">COMMAND CONSOLE</div>' \
'            <div class="panel-content" id="command-console">' \
'                <div id="console-output"></div>' \
'                <div class="console-input">' \
'                    <span class="console-prompt">duke></span>' \
'                    <input type="text" id="console-input-field" placeholder="make chimera.scan --env=prod">' \
'                </div>' \
'            </div>' \
'        </div>' \
'    </footer>' \
'</body>' \
'</html>' \
> $(HTML_FILE)

# CSS File Generation
$(CSS_FILE): $(TARGET_DIR)
	@echo "[DUKE] Engineering visual fabric -> $(CSS_FILE)"
	@printf '%s\n' \
'/* Copyright (c) 2025 Devin B. Royal. All Rights Reserved. */' \
'@import url("https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;700&display=swap");' \
'' \
':root {' \
'    --font-family: "Inter", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;' \
'    --color-dark-bg: #03050a;' \
'    --color-panel-bg: #0a0f1acc; /* 80% opacity */' \
'    --color-border: #2a2e49;' \
'    --color-text-primary: #e0e0f0;' \
'    --color-text-secondary: #a0a0b8;' \
'    --color-text-header: #ffffff;' \
'    --color-shadow: #00000080;' \
'' \
'    --color-safe: #00ffaa;' \
'    --color-safe-dim: #004d33;' \
'    --color-ops: #00aaff;' \
'    --color-ops-dim: #00334d;' \
'    --color-god: #ff0055;' \
'    --color-god-dim: #4d001a;' \
'' \
'    --color-status-green: #22ff99;' \
'    --color-status-amber: #ffdd00;' \
'    --color-status-red: #ff3333;' \
'' \
'    --backdrop-blur: 10px;' \
'    --border-radius: 8px;' \
'    --transition-speed: 0.3s;' \
'}' \
'' \
'* {' \
'    margin: 0;' \
'    padding: 0;' \
'    box-sizing: border-box;' \
'}' \
'' \
'html, body {' \
'    width: 100vw;' \
'    height: 100vh;' \
'    overflow: hidden;' \
'    font-family: var(--font-family);' \
'    color: var(--color-text-primary);' \
'    background-color: var(--color-dark-bg);' \
'    background-image: ' \
'        linear-gradient(var(--color-border) 1px, transparent 1px),' \
'        linear-gradient(90deg, var(--color-border) 1px, transparent 1px);' \
'    background-size: 40px 40px;' \
'    background-position: -1px -1px;' \
'    position: relative;' \
'}' \
'' \
'body::before {' \
'    content: "";' \
'    position: absolute;' \
'    top: 0; left: 0; right: 0; bottom: 0;' \
'    background: radial-gradient(ellipse at center, transparent 0%, var(--color-dark-bg) 70%);' \
'    pointer-events: none;' \
'}' \
'' \
'a { color: var(--color-ops); text-decoration: none; }' \
'a:hover { text-decoration: underline; }' \
'' \
'/* --- Panel Base --- */' \
'.panel {' \
'    background: var(--color-panel-bg);' \
'    border: 1px solid var(--color-border);' \
'    border-radius: var(--border-radius);' \
'    box-shadow: 0 4px 30px var(--color-shadow);' \
'    backdrop-filter: blur(var(--backdrop-blur));' \
'    -webkit-backdrop-filter: blur(var(--backdrop-blur));' \
'    display: flex;' \
'    flex-direction: column;' \
'}' \
'' \
'.panel-header {' \
'    font-size: 0.8rem;' \
'    font-weight: 700;' \
'    letter-spacing: 0.1em;' \
'    text-transform: uppercase;' \
'    color: var(--color-text-header);' \
'    border-bottom: 1px solid var(--color-border);' \
'    padding: 10px 12px;' \
'    flex-shrink: 0;' \
'}' \
'' \
'.panel-content {' \
'    padding: 12px;' \
'    font-size: 0.85rem;' \
'    color: var(--color-text-secondary);' \
'    flex-grow: 1;' \
'    overflow-y: auto;' \
'    /* Custom scrollbar */' \
'    scrollbar-width: thin;' \
'    scrollbar-color: var(--color-border) transparent;' \
'}' \
'.panel-content::-webkit-scrollbar {' \
'    width: 6px;' \
'}' \
'.panel-content::-webkit-scrollbar-track {' \
'    background: transparent;' \
'}' \
'.panel-content::-webkit-scrollbar-thumb {' \
'    background-color: var(--color-border);' \
'    border-radius: 3px;' \
'}' \
'' \
'/* --- Top Bar --- */' \
'#top-bar {' \
'    position: absolute;' \
'    top: 0; left: 0; right: 0;' \
'    height: 50px;' \
'    background: var(--color-panel-bg);' \
'    border-bottom: 1px solid var(--color-border);' \
'    backdrop-filter: blur(var(--backdrop-blur));' \
'    -webkit-backdrop-filter: blur(var(--backdrop-blur));' \
'    display: flex;' \
'    align-items: center;' \
'    justify-content: space-between;' \
'    padding: 0 20px;' \
'    font-size: 0.8rem;' \
'    z-index: 1000;' \
'}' \
'' \
'#top-bar > div {' \
'    display: flex;' \
'    align-items: center;' \
'    gap: 15px;' \
'}' \
'' \
'.top-left .logo-title {' \
'    font-size: 1.1rem; font-weight: 700; color: var(--color-text-header);' \
'}' \
'.top-left .version { font-weight: 300; color: var(--color-text-secondary); }' \
'' \
'.mode-toggles button {' \
'    background: transparent;' \
'    border: 1px solid var(--color-border);' \
'    color: var(--color-text-secondary);' \
'    padding: 4px 10px;' \
'    border-radius: 4px;' \
'    cursor: pointer;' \
'    font-size: 0.7rem; font-weight: 700; letter-spacing: 0.05em;' \
'    transition: var(--transition-speed);' \
'}' \
'.mode-toggles button:hover { background: var(--color-border); }' \
'' \
'.status-chip {' \
'    background: #00000033;' \
'    border: 1px solid var(--color-border);' \
'    padding: 4px 10px;' \
'    border-radius: 4px;' \
'    color: var(--color-text-secondary);' \
'}' \
'.status-chip .value { color: var(--color-text-primary); font-weight: 500; }' \
'.status-chip#status-cicd .value.green { color: var(--color-status-green); }' \
'.status-chip#status-cicd .value.red { color: var(--color-status-red); }' \
'' \
'.compliance-badges span {' \
'    margin: 0 3px; padding: 2px 4px; border-radius: 3px;' \
'    font-size: 0.7rem; font-weight: 700; color: var(--color-dark-bg);' \
'    background: var(--color-text-secondary); opacity: 0.3;' \
'}' \
'' \
'.top-right .user-info { font-weight: 500; color: var(--color-text-header); }' \
'.top-right .clock { font-size: 0.8rem; color: var(--color-text-secondary); }' \
'.top-right .command-palette {' \
'    border: 1px solid var(--color-border); background: #00000033;' \
'    padding: 4px 6px; border-radius: 4px; font-size: 0.7rem;' \
'    color: var(--color-text-secondary);' \
'}' \
'.qaos-core-status { display: flex; align-items: center; gap: 8px; font-weight: 700; }' \
'.qaos-core-status .pulsing-ring {' \
'    width: 10px; height: 10px; border-radius: 50%;' \
'    background: var(--color-status-green);' \
'    box-shadow: 0 0 8px var(--color-status-green);' \
'    animation: pulse 1.5s infinite;' \
'}' \
'' \
'@keyframes pulse { 0%, 100% { opacity: 1; } 50% { opacity: 0.3; } }' \
'' \
'/* --- Cockpit Layout --- */' \
'#cockpit {' \
'    position: absolute;' \
'    top: 50px; bottom: 150px; /* 150px for bottom strip */' \
'    left: 0; right: 0;' \
'    display: grid;' \
'    grid-template-columns: 300px 1fr 350px;' \
'    grid-template-rows: 1fr;' \
'    gap: 15px;' \
'    padding: 15px;' \
'}' \
'' \
'/* --- Left Panels --- */' \
'#left-panels {' \
'    display: flex; flex-direction: column; gap: 15px;' \
'    height: 100%;' \
'}' \
'#ci-panel { min-height: 40%; }' \
'#infra-panel { flex-grow: 1; }' \
'.infra-section { margin-bottom: 15px; }' \
'.infra-header { font-weight: 700; color: var(--color-text-primary); margin-bottom: 5px; }' \
'.tf-env, .ansible-summary, .infra-status { padding-left: 10px; margin-bottom: 3px; }' \
'.status-dot { display: inline-block; width: 8px; height: 8px; border-radius: 50%; margin-right: 5px; }' \
'.status-dot.green { background: var(--color-status-green); }' \
'.status-dot.red { background: var(--color-status-red); }' \
'.env-name { display: inline-block; width: 50px; font-weight: 500; }' \
'' \
'/* --- Right Panel --- */' \
'#right-panel { height: 100%; }' \
'#detail-placeholder { text-align: center; margin-top: 50px; }' \
'.detail-tags { margin-bottom: 15px; display: flex; flex-wrap: wrap; gap: 5px; }' \
'.detail-tags span {' \
'    background: var(--color-border); color: var(--color-text-secondary);' \
'    font-size: 0.7rem; padding: 2px 6px; border-radius: 3px;' \
'}' \
'.detail-section { margin-bottom: 15px; }' \
'.detail-header { font-weight: 700; color: var(--color-text-primary); margin-bottom: 8px; }' \
'.make-targets { display: flex; flex-wrap: wrap; gap: 5px; margin: 10px 0; }' \
'.make-targets span { font-family: monospace; background: #00000033; padding: 3px 6px; border-radius: 3px; }' \
'.cta-button { background: var(--color-ops); color: var(--color-dark-bg); border: none; padding: 8px 12px; border-radius: 4px; cursor: pointer; font-weight: 700; }' \
'.cta-button:hover { background: #fff; }' \
'#detail-last-scan, #detail-build-status { margin-bottom: 5px; }' \
'#detail-sbom-link, #detail-sarif-link { display: block; margin-top: 5px; }' \
'.health-indicators { display: flex; gap: 10px; }' \
'.health-indicators span { font-weight: 500; }' \
'.health-indicators span.green { color: var(--color-status-green); }' \
'.health-indicators span.red { color: var(--color-status-red); }' \
'' \
'/* --- Bottom Strip --- */' \
'#bottom-strip {' \
'    position: absolute;' \
'    bottom: 0; left: 0; right: 0;' \
'    height: 150px;' \
'    display: grid;' \
'    grid-template-columns: 1fr 1fr;' \
'    gap: 15px;' \
'    padding: 0 15px 15px 15px;' \
'}' \
'#event-stream-panel, #console-panel { height: 100%; }' \
'#event-stream { font-family: monospace; font-size: 0.75rem; }' \
'#event-stream .log-line { white-space: pre; margin-bottom: 2px; }' \
'.log-info { color: var(--color-text-secondary); }' \
'.log-warn { color: var(--color-status-amber); }' \
'.log-error { color: var(--color-status-red); }' \
'.log-god { color: var(--color-god); font-weight: 700; }' \
'' \
'#command-console { display: flex; flex-direction: column; height: 100%; }' \
'#console-output { flex-grow: 1; overflow-y: auto; font-family: monospace; font-size: 0.8rem; }' \
'.console-input { display: flex; border-top: 1px solid var(--color-border); padding-top: 5px; }' \
'.console-prompt { font-family: monospace; color: var(--color-text-primary); padding-right: 5px; }' \
'#console-input-field {' \
'    background: transparent; border: none; outline: none;' \
'    color: var(--color-text-primary); font-family: monospace; font-size: 0.8rem; width: 100%;' \
'}' \
'' \
'/* --- Central Core Graph --- */' \
'#central-core { position: relative; display: flex; align-items: center; justify-content: center; flex-direction: column; }' \
'.core-graph { position: relative; width: 500px; height: 500px; }' \
'' \
'.hex-inner {' \
'    width: 100%; height: 100%;' \
'    display: flex; flex-direction: column; align-items: center; justify-content: center;' \
'    text-align: center; font-weight: 700; font-size: 0.8rem;' \
'    transition: var(--transition-speed);' \
'    cursor: pointer;' \
'    color: var(--color-text-header);' \
'}' \
'.hex-inner span { font-size: 0.6rem; font-weight: 300; color: var(--color-text-secondary); text-transform: uppercase; }' \
'' \
'.core-node, .core-node-center {' \
'    position: absolute;' \
'    width: 100px; height: 115px; /* 100 * 1.1547 */' \
'    background: var(--color-ops-dim);' \
'    clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);' \
'    transition: var(--transition-speed);' \
'}' \
'.core-node::before, .core-node-center::before {' \
'    content: ""; position: absolute; top: -2px; left: -2px; right: -2px; bottom: -2px;' \
'    background: var(--color-ops);' \
'    clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);' \
'    z-index: -1;' \
'    transition: var(--transition-speed);' \
'}' \
'.core-node:hover .hex-inner, .core-node.selected .hex-inner {' \
'    transform: scale(0.95);' \
'    background: var(--color-ops);' \
'}' \
'' \
'.core-node-center { width: 140px; height: 161px; top: calc(50% - 80.5px); left: calc(50% - 70px); background: var(--color-god-dim); }' \
'.core-node-center::before { background: var(--color-god); animation: pulse-god 2s infinite; }' \
'.core-node-center .hex-inner { font-size: 1rem; }' \
'' \
'.tooltip { ' \
'    position: absolute; background: #000; border: 1px solid var(--color-border);' \
'    padding: 10px; border-radius: 4px; font-size: 0.8rem; pointer-events: none;' \
'    opacity: 0; transition: opacity 0.2s; z-index: 2000; min-width: 250px;' \
'}' \
'.tooltip-title { font-weight: 700; color: var(--color-text-header); }' \
'.tooltip-lang { font-style: italic; color: var(--color-text-secondary); margin: 3px 0; }' \
'.tooltip-make { font-family: monospace; color: var(--color-text-primary); }' \
'.tooltip-metrics { border-top: 1px dashed var(--color-border); margin-top: 5px; padding-top: 5px; }' \
'' \
'/* --- Chimera Focus Banners --- */' \
'.chimera-focus {' \
'    position: absolute;' \
'    bottom: 20px;' \
'    text-align: center;' \
'    transition: var(--transition-speed);' \
'}' \
'.banner-main { font-size: 1.1rem; font-weight: 500; color: var(--color-text-header); }' \
'.banner-sub { font-size: 0.9rem; color: var(--color-text-secondary); margin-top: 5px; }' \
'.banner-cta { margin-top: 15px; display: flex; gap: 15px; justify-content: center; }' \
'.banner-cta a {' \
'    border: 1px solid var(--color-ops); color: var(--color-ops);' \
'    padding: 8px 12px; border-radius: 4px; text-decoration: none;' \
'    font-weight: 500; font-size: 0.8rem;' \
'}' \
'.banner-cta a:hover { background: var(--color-ops); color: var(--color-dark-bg); }' \
'' \
'/* --- Node Positioning --- */' \
'/* These are approximate, JS can override */' \
'#node-chimera { top: 0; left: calc(50% - 50px); }' \
'#node-aegis { top: 75px; left: calc(100% - 100px); }' \
'#node-sentry { top: 225px; left: calc(100% - 100px); }' \
'#node-veritas { top: 350px; left: calc(50% - 50px); }' \
'#node-synergy { top: 225px; left: 0; }' \
'#node-clarity { top: 75px; left: 0; }' \
'/* Need to add orchard and connect */' \
'#node-orchard { top: calc(50% - 57.5px); left: 20px; }' \
'#node-connect { top: calc(50% - 57.5px); right: 20px; }' \
'/* Re-adjusting all 8 */' \
'#node-chimera { top: 15px; left: calc(50% - 50px); } /* N */' \
'#node-aegis { top: 85px; left: calc(50% + 120px); } /* NE */' \
'#node-sentry { top: 245px; left: calc(50% + 120px); } /* SE */' \
'#node-veritas { top: 370px; left: calc(50% - 50px); } /* S */' \
'#node-synergy { top: 245px; left: calc(50% - 170px); } /* SW */' \
'#node-clarity { top: 85px; left: calc(50% - 170px); } /* NW */' \
'#node-orchard { top: 180px; left: calc(50% - 240px); } /* W */' \
'#node-connect { top: 180px; left: calc(50% + 190px); } /* E */' \
'' \
'/* --- Node Status & Colors --- */' \
'.core-node[data-status="healthy"]::before { background: var(--color-status-green); }' \
'.core-node[data-status="building"]::before { background: var(--color-status-amber); animation: pulse-amber 1.5s infinite; }' \
'.core-node[data-status="failed"]::before { background: var(--color-status-red); animation: pulse-red 1s infinite; }' \
'' \
'.core-node[data-color="gcp"] { background: var(--color-ops-dim); }' \
'.core-node[data-color="aws"] { background: #ff990033; }' \
'.core-node[data-color="aws"]::before { background: #ff9900; }' \
'.core-node[data-color="azure"] { background: #0078d433; }' \
'.core-node[data-color="azure"]::before { background: #0078d4; }' \
'.core-node[data-color="oracle"] { background: #f8000033; }' \
'.core-node[data-color="oracle"]::before { background: #f80000; }' \
'.core-node[data-color="apple"] { background: #aaaaaa33; }' \
'.core-node[data-color="apple"]::before { background: #aaaaaa; }' \
'.core-node[data-color="meta"] { background: #1877f233; }' \
'.core-node[data-color="meta"]::before { background: #1877f2; }' \
'.core-node[data-color="ibm"] { background: #0062ff33; }' \
'.core-node[data-color="ibm"]::before { background: #0062ff; }' \
'.core-node[data-color="openai"] { background: #10a37f33; }' \
'.core-node[data-color="openai"]::before { background: #10a37f; }' \
'' \
'@keyframes pulse-amber { 0%, 100% { box-shadow: 0 0 12px var(--color-status-amber); } 50% { box-shadow: 0 0 0px var(--color-status-amber); } }' \
'@keyframes pulse-red { 0%, 100% { box-shadow: 0 0 15px var(--color-status-red); } 50% { box-shadow: 0 0 3px var(--color-status-red); } }' \
'@keyframes pulse-god { 0%, 100% { box-shadow: 0 0 20px var(--color-god); opacity: 1; } 50% { box-shadow: 0 0 5px var(--color-god); opacity: 0.7; } }' \
'' \
'/* --- Mode Switching --- */' \
'body.safe-mode .mode-toggles #mode-safe { background: var(--color-safe); color: var(--color-dark-bg); }' \
'body.ops-mode .mode-toggles #mode-ops { background: var(--color-ops); color: var(--color-dark-bg); }' \
'body.god-mode .mode-toggles #mode-god { background: var(--color-god); color: var(--color-dark-bg); }' \
'' \
'body.safe-mode .compliance-badges span { opacity: 0.3; }' \
'body.ops-mode .compliance-badges span { opacity: 0.8; }' \
'body.god-mode .compliance-badges span { opacity: 1; background: var(--color-god); color: var(--color-dark-bg); }' \
'' \
'body.safe-mode #central-core, body.safe-mode #left-panels, body.safe-mode #right-panel, body.safe-body #bottom-strip { filter: grayscale(50%); }' \
'body.god-mode .core-node-center::before { animation: pulse-god 1s infinite; }' \
'body.god-mode .qaos-core-status .pulsing-ring { background: var(--color-god); box-shadow: 0 0 12px var(--color-god); }' \
> $(CSS_FILE)

# JavaScript File Generation
$(JS_FILE): $(TARGET_DIR)
	@echo "[DUKE] Engineering cognitive layer -> $(JS_FILE)"
	@printf '%s\n' \
'/* Copyright (c) 2025 Devin B. Royal. All Rights Reserved. */' \
'document.addEventListener("DOMContentLoaded", () => {' \
'    const projectData = {' \
'        "chimera": {' \
'            title: "CHIMERA™",' \
'            subtitle: "GCP / K8s / Governance",' \
'            purpose: "Internal Developer Platform (IDP) for GCP & Kubernetes. Manages governance, SBOM, and policy-as-code.",' \
'            tags: ["GCP", "Kubernetes", "SPDX", "SBOM", "Policy-as-Code", "Go", "Python"],' \
'            make: "build test scan package",' \
'            metrics: { latency: "120ms", errorRate: "0.05%", builds: 42 },' \
'            color: "gcp",' \
'            build: { status: "Build #2049: SUCCESS", commit: "a4fde01" },' \
'            scan: { critical: 0, high: 2, medium: 5 },' \
'            runtime: { targets: "chimera-dev, chimera-prod", deploy: "15m ago" },' \
'            health: { api: "healthy", workers: "healthy" }' \
'        },' \
'        "aegis": {' \
'            title: "AEGIS™",' \
'            subtitle: "AWS / Security Pipelines",' \
'            purpose: "Security & Guardrails for AWS. Manages CI/CD security, IAM policies, and real-time threat detection.",' \
'            tags: ["AWS", "Security", "IAM", "CI/CD", "Java", "Rust"],' \
'            make: "build test scan package-lambda",' \
'            metrics: { latency: "40ms", errorRate: "0.01%", builds: 78 },' \
'            color: "aws",' \
'            build: { status: "Build #1102: SUCCESS", commit: "b9c011a" },' \
'            scan: { critical: 0, high: 0, medium: 1 },' \
'            runtime: { targets: "aegis-scanner, aegis-remediator", deploy: "4h ago" },' \
'            health: { scanner: "healthy", remediator: "healthy" }' \
'        },' \
'        "sentry": {' \
'            title: "SENTRY™",' \
'            subtitle: "Azure / Telemetry & Guardrails",' \
'            purpose: "Telemetry and Guardrails for Azure. Monitors compliance, logs, and metrics against security baselines.",' \
'            tags: ["Azure", "Telemetry", "Compliance", "C#", ".NET"],' \
'            make: "build test scan package-func",' \
'            metrics: { latency: "80ms", errorRate: "0.02%", builds: 31 },' \
'            color: "azure",' \
'            build: { status: "Build #904: FAILED", commit: "c03f8a2" },' \
'            scan: { critical: 1, high: 4, medium: 10 },' \
'            runtime: { targets: "sentry-collector (prod)", deploy: "2d ago" },' \
'            health: { collector: "degraded", api: "healthy" }' \
'        },' \
'        "veritas": {' \
'            title: "VERITAS™",' \
'            subtitle: "Oracle / Data & Audit",' \
'            purpose: "Data integrity and audit platform for Oracle DB. Ensures data compliance and manages audit trails.",' \
'            tags: ["Oracle", "Database", "Audit", "PL/SQL", "Java"],' \
'            make: "build test-db scan-sql",' \
'            metrics: { latency: "300ms", errorRate: "0.00%", builds: 10 },' \
'            color: "oracle",' \
'            build: { status: "Build #109: SUCCESS", commit: "f1a9e20" },' \
'            scan: { critical: 0, high: 1, medium: 1 },' \
'            runtime: { targets: "veritas-db-prod, veritas-api", deploy: "1h ago" },' \
'            health: { api: "healthy", db-conn: "healthy" }' \
'        },' \
'        "synergy": {' \
'            title: "SYNERGY™",' \
'            subtitle: "Apple / Edge & Client",' \
'            purpose: "Edge computing and client-side logic for Apple devices. Manages secure enclave and on-device processing.",' \
'            tags: ["Apple", "Edge", "Swift", "C++", "Security"],' \
'            make: "build test scan package-framework",' \
'            metrics: { latency: "N/A", errorRate: "N/A", builds: 25 },' \
'            color: "apple",' \
'            build: { status: "Build #304: SUCCESS", commit: "e5f0a1b" },' \
'            scan: { critical: 0, high: 0, medium: 3 },' \
'            runtime: { targets: "iOS 17.x, macOS 14.x", deploy: "N/A" },' \
'            health: { core: "healthy", enclave: "healthy" }' \
'        },' \
'        "clarity": {' \
'            title: "CLARITY™",' \
'            subtitle: "Meta / Analytics & Signals",' \
'            purpose: "Real-time analytics and signal processing from Meta platforms. Ingests and analyzes user interaction data.",' \
'            tags: ["Meta", "Analytics", "Signals", "Hack", "Python"],' \
'            make: "build test scan",' \
'            metrics: { latency: "10ms", errorRate: "0.50%", builds: 102 },' \
'            color: "meta",' \
'            build: { status: "Build #4091: SUCCESS", commit: "d8c3b01" },' \
'            scan: { critical: 0, high: 3, medium: 3 },' \
'            runtime: { targets: "clarity-ingestor, clarity-api", deploy: "5m ago" },' \
'            health: { ingestor: "healthy", api: "healthy" }' \
'        },' \
'        "orchard": {' \
'            title: "ORCHARD™",' \
'            subtitle: "IBM / Legacy & Mainframe",' \
'            purpose: "Modernization layer for IBM Mainframes. Provides REST/MQ gateways to legacy COBOL applications.",' \
'            tags: ["IBM", "Mainframe", "MQ", "Java", "COBOL"],' \
'        ' \
'    make: "build test scan-cobol package-ear",' \
'            metrics: { latency: "800ms", errorRate: "0.10%", builds: 5 },' \
'            color: "ibm",' \
'            build: { status: "Build #55: SUCCESS", commit: "a99b0c2" },' \
'            scan: { critical: 0, high: 1, medium: 8 },' \
'            runtime: { targets: "zOS-CICS, mq-gateway", deploy: "8h ago" },' \
'            health: { cics: "healthy", mq: "healthy" }' \
'        },' \
'        "connect": {' \
'            title: "CONNECT™",' \
'            subtitle: "OpenAI / AI & LLM Control Plane",' \
'            purpose: "Control plane for managing OpenAI models. Handles prompt engineering, security, and cost control.",' \
'            tags: ["OpenAI", "LLM", "AI", "Python", "API"],' \
'            make: "build test scan package-wheel",' \
'            metrics: { latency: "500ms", errorRate: "0.20%", builds: 50 },' \
'            color: "openai",' \
'            build: { status: "Build #450: BUILDING", commit: "e11a0c3" },' \
'            scan: { critical: 0, high: 0, medium: 0 },' \
'            runtime: { targets: "connect-api-prod", deploy: "20m ago" },' \
'            health: { api: "healthy", gpt4-link: "healthy" }' \
'        }' \
'    };' \
'' \
'    const DOM = {' \
'        body: document.body,' \
'        modeToggles: document.querySelectorAll(".mode-toggle"),' \
'        status: {' \
'            cicd: document.querySelector("#status-cicd .value"),' \
'            security: document.querySelector("#status-security .value"),' \
'            infra: document.querySelector("#status-infra .value")' \
'        },' \
'        clock: {' \
'            utc: document.getElementById("time-utc"),' \
'            local: document.getElementById("time-local")' \
'        },' \
'        eventStream: document.getElementById("event-stream"),' \
'        consoleInput: document.getElementById("console-input-field"),' \
'        consoleOutput: document.getElementById("console-output"),' \
'        coreNodes: document.querySelectorAll(".core-node"),' \
'        tooltip: document.getElementById("tooltip"),' \
'        rightPanel: document.getElementById("right-panel"),' \
'        detail: {' \
'            header: document.getElementById("detail-header"),' \
'            content: document.getElementById("detail-content"),' \
'            placeholder: document.getElementById("detail-placeholder"),' \
'            template: document.getElementById("detail-template")' \
'        },' \
'        ciList: document.getElementById("ci-pipeline-list"),' \
'        chimeraBanners: document.getElementById("chimera-banners")' \
'    };' \
'' \
'    let currentMode = "safe";' \
'    let selectedNode = null;' \
'' \
'    /* --- Event Log --- */' \
'    function logEvent(message, level = "info") {' \
'        const line = document.createElement("div");' \
'        line.className = `log-line log-${level}`;' \
'        line.textContent = `[${new Date().toLocaleTimeString()}] ${message}`;' \
'        DOM.eventStream.appendChild(line);' \
'        DOM.eventStream.scrollTop = DOM.eventStream.scrollHeight;' \
'    }' \
'' \
'    /* --- Mode Switching --- */' \
'    function setMode(mode) {' \
'        currentMode = mode;' \
'        DOM.body.className = `${mode}-mode`;' \
'        DOM.modeToggles.forEach(btn => {' \
'            btn.classList.toggle("active", btn.dataset.mode === mode);' \
'        });' \
'        logEvent(`System mode changed to ${mode.toUpperCase()}`, mode === "god" ? "god" : "info");' \
'        if (mode === "god") {' \
'            logEvent("WARNING: GOD MODE ACTIVE. Safety interlocks disabled.", "god");' \
'        }' \
'    }' \
'' \
'    /* --- Clock --- */' \
'    function updateClock() {' \
'        const now = new Date();' \
'        DOM.clock.utc.textContent = now.toLocaleTimeString("en-US", { timeZone: "UTC", hour12: false });' \
'        DOM.clock.local.textContent = now.toLocaleTimeString("en-US", { hour12: false });' \
'    }' \
'' \
'    /* --- Project Detail Panel --- */' \
'    function showProjectDetails(id) {' \
'        const data = projectData[id];' \
'        if (!data) return;' \
'' \
'        if (selectedNode) selectedNode.classList.remove("selected");' \
'        selectedNode = document.getElementById(`node-${id}`);' \
'        if (selectedNode) selectedNode.classList.add("selected");' \
'' \
'        DOM.detail.placeholder.style.display = "none";' \
'        const content = DOM.detail.template.content.cloneNode(true);' \
'' \
'        DOM.detail.header.textContent = `${data.title} • ${data.subtitle}`;' \
'        content.getElementById("detail-tags").innerHTML = data.tags.map(tag => `<span>${tag}</span>`).join("");' \
'        content.getElementById("detail-build-status").textContent = `${data.build.status} (commit ${data.build.commit})`;' \
'        content.getElementById("detail-make-targets").innerHTML = data.make.split(" ").map(t => `<span>${t}</span>`).join("");' \
'        content.getElementById("detail-last-scan").textContent = `Last Scan: ${data.scan.critical} Crit • ${data.scan.high} High • ${data.scan.medium} Med`;' \
'        content.getElementById("detail-runtime-targets").textContent = `Targets: ${data.runtime.targets}`;' \
'        content.getElementById("detail-last-deploy").textContent = `Last Deploy: ${data.runtime.deploy}`;' \
'' \
'        const health = content.getElementById("detail-health");' \
'        health.innerHTML = Object.entries(data.health).map(([key, val]) => {' \
'            const statusClass = val === "healthy" ? "green" : "red";' \
'            return `<span>${key.toUpperCase()}: <span class="${statusClass}">${val}</span></span>`;' \
'        }).join("");' \
'' \
'        DOM.detail.content.innerHTML = "";' \
'        DOM.detail.content.appendChild(content);' \
'        logEvent(`Selected project: ${data.title}`);' \
'' \
'        DOM.chimeraBanners.style.opacity = (id === "chimera") ? "1" : "0";' \
'    }' \
'' \
'    /* --- Node Tooltips --- */' \
'    function showTooltip(e, id) {' \
'        const data = projectData[id];' \
'        if (!data) return;' \
'        DOM.tooltip.style.opacity = "1";' \
'        DOM.tooltip.innerHTML = `\' \
'            <div class="tooltip-title">${data.title}</div>\' \
'            <div class="tooltip-lang">${data.tags.slice(-2).join(", ")}</div>\' \
'            <div>${data.purpose.split(".")[0]}</div>\' \
'            <div class="tooltip-metrics">\' \
'                <div>Metrics: ${data.metrics.latency} / ${data.metrics.errorRate} / ${data.metrics.builds} builds</div>\' \
'                <div class="tooltip-make">make ${data.make.split(" ")[0]}</div>\' \
'            </div>\' \
'        `;' \
'        DOM.tooltip.style.left = `${e.pageX + 15}px`;' \
'        DOM.tooltip.style.top = `${e.pageY + 15}px`;' \
'    }' \
'    function hideTooltip() {' \
'        DOM.tooltip.style.opacity = "0";' \
'    }' \
'' \
'    /* --- Console --- */' \
'    function handleConsoleInput(e) {' \
'        if (e.key === "Enter") {' \
'            const command = e.target.value;' \
'            const outputLine = document.createElement("div");' \
'            outputLine.innerHTML = `<span class="console-prompt">duke></span> ${command}`;' \
'            DOM.consoleOutput.appendChild(outputLine);' \
'' \
'            logEvent(`Command executed: ${command}`, "info");' \
'            processCommand(command);' \
'            e.target.value = "";' \
'            DOM.consoleOutput.scrollTop = DOM.consoleOutput.scrollHeight;' \
'        }' \
'    }' \
'    function processCommand(command) {' \
'        const args = command.split(" ");' \
'        const cmd = args[0];' \
'        const response = document.createElement("div");' \
'        let responseText = ``;' \
'' \
'        if (currentMode !== "god" && (cmd.includes("prod") || cmd.includes("deploy") || cmd.includes("god"))) {' \
'            responseText = `ERROR: Permission denied. Switch to GOD MODE for production access.`;' \
'            response.style.color = "var(--color-status-red)";' \
'        } else if (command.startsWith("make")) {' \
'            responseText = `Executing \`${command}\`... Task queued.`;' \
'        } else if (command.startsWith("show status")) {' \
'            const proj = args[2];' \
'            if (projectData[proj]) {' \
'                responseText = `Status for ${proj}: ${projectData[proj].build.status}, Health: ${Object.values(projectData[proj].health).every(h => h === "healthy") ? "OK" : "DEGRADED"}`;' \
'            } else {' \
'                responseText = `Unknown project: ${proj}`;' \
'            }' \
'        } else if (command === "clear") {' \
'            DOM.consoleOutput.innerHTML = "";' \
'        } else {' \
'            responseText = `Unknown command: ${cmd}`;' \
'        }' \
'' \
'        if (responseText) {' \
'            response.textContent = responseText;' \
'            DOM.consoleOutput.appendChild(response);' \
'        }' \
'    }' \
'' \
'    /* --- Simulation & Initialization --- */' \
'    function initDashboard() {' \
'        setMode(currentMode);' \
'        updateClock();' \
'        setInterval(updateClock, 1000);' \
'' \
'        logEvent("Enterprise-OS v3.0 initializing...");' \
'        logEvent("DUKEªٱ QAOS CORE: ONLINE.");' \
'        logEvent("Connecting to all project nodes...");' \
'' \
'        // Init Mode Toggles' \
'        DOM.modeToggles.forEach(btn => {' \
'            btn.addEventListener("click", () => setMode(btn.dataset.mode));' \
'        });' \
'' \
'        // Init Core Nodes' \
'        DOM.coreNodes.forEach(node => {' \
'            const id = node.dataset.id;' \
'            const data = projectData[id];' \
'            if(data) {' \
'                node.dataset.color = data.color;' \
'            }' \
'            node.addEventListener("click", () => showProjectDetails(id));' \
'            node.addEventListener("mouseover", (e) => showTooltip(e, id));' \
'            node.addEventListener("mouseout", hideTooltip);' \
'        });' \
'' \
'        // Init Console' \
'        DOM.consoleInput.addEventListener("keydown", handleConsoleInput);' \
'' \
'        // Start simulation' \
'        simulateGlobalStatus();' \
'        initPipelines();' \
'        showProjectDetails("chimera"); // Start focused on Chimera' \
'        logEvent("Dashboard ready. SAFE MODE active.", "info");' \
'    }' \
'' \
'    function initPipelines() {' \
'        DOM.ciList.innerHTML = "";' \
'        Object.keys(projectData).forEach(id => {' \
'            const data = projectData[id];' \
'            const status = data.build.status.toLowerCase();' \
'            let state = "success";' \
'            if (status.includes("failed")) state = "failed";' \
'            if (status.includes("building")) state = "running";' \
'' \
'            const pipelineEl = document.createElement("div");' \
'            pipelineEl.className = "ci-pipeline";' \
'            pipelineEl.innerHTML = `\' \
'                <span class="pipeline-name">${data.title}</span>\' \
'                <span class="pipeline-status ${state}">${state.toUpperCase()}</span>\' \
'                <div class="pipeline-stages">\' \
'                    <span class="stage ${state}">B</span>\' \
'                    <span class="stage ${state}">T</span>\' \
'                    <span class="stage ${state}">S</span>\' \
'                    <span class="stage ${state}">P</span>\' \
'                </div>\' \
'            `;' \
'            DOM.ciList.appendChild(pipelineEl);' \
'        });' \
'        // Add CSS for pipelines' \
'        const style = document.createElement("style");' \
'        style.innerHTML = `\' \
'            .ci-pipeline { display: grid; grid-template-columns: 1fr 60px auto; align-items: center; font-size: 0.8rem; margin-bottom: 5px; }' \
'            .pipeline-name { font-weight: 500; }' \
'            .pipeline-status { font-size: 0.7rem; font-weight: 700; }' \
'            .pipeline-status.success { color: var(--color-status-green); }' \
'            .pipeline-status.failed { color: var(--color-status-red); }' \
'            .pipeline-status.running { color: var(--color-status-amber); }' \
'            .pipeline-stages { display: flex; gap: 3px; }' \
'            .pipeline-stages .stage { width: 18px; height: 18px; font-size: 0.7rem; font-weight: 700; display: flex; align-items: center; justify-content: center; border-radius: 3px; background: var(--color-border); color: var(--color-text-secondary); }' \
'            .pipeline-stages .stage.success { background: var(--color-status-green); color: var(--color-dark-bg); }' \
'            .pipeline-stages .stage.failed { background: var(--color-status-red); color: #fff; }' \
'            .pipeline-stages .stage.running { background: var(--color-status-amber); color: var(--color-dark-bg); }' \
'        `;' \
'        document.head.appendChild(style);' \
'    }' \
'' \
'    function simulateGlobalStatus() {' \
'        // Simulate Node Status' \
'        DOM.coreNodes.forEach(node => {' \
'            const id = node.dataset.id;' \
'            const status = projectData[id].build.status.toLowerCase();' \
'            if (status.includes("failed")) node.dataset.status = "failed";' \
'            else if (status.includes("building")) node.dataset.status = "building";' \
'            else node.dataset.status = "healthy";' \
'        });' \
'' \
'        // Simulate Top Bar' \
'        DOM.status.cicd.textContent = "ALL PIPELINES STABLE";' \
'        DOM.status.cicd.className = "value green";' \
'        if (projectData.sentry.build.status.includes("FAILED")) {' \
'            DOM.status.cicd.textContent = "1 FAILED";' \
'            DOM.status.cicd.className = "value red";' \
'        }' \
'' \
'        const totalVulns = Object.values(projectData).reduce((sum, p) => sum + p.scan.critical, 0);' \
'        DOM.status.security.textContent = `${totalVulns} CRITICAL VULNS`;' \
'        if (totalVulns > 0) DOM.status.security.style.color = "var(--color-status-red)";' \
'' \
'        DOM.status.infra.textContent = "DRIFT DETECTED";' \
'        DOM.status.infra.style.color = "var(--color-status-red)";' \
'    }' \
'' \
'    initDashboard();' \
'});' \
> $(JS_FILE)
