# HACP-PV Polarimeter Operational Software (v2.5.0)

Standalone, ready-to-run customer distribution of the **HACP-PV Polarimeter Operational Dashboard & Hardware Controller**.

### Quick Download
👉 **[Download Latest Release (v2.5.0)](https://github.com/adelafrance/HACP-Software-Release/releases/latest)**
- **Windows 10/11 (x64)**: Download `HACP-Field-v2.5.0-windows-amd64-py312.zip`, extract all, and double-click `Start_HACP.bat`.
- **macOS (Apple Silicon — 1-Line Install, No Gatekeeper Prompt)**:
  ```bash
  curl -fsSL https://raw.githubusercontent.com/adelafrance/HACP-Software-Release/main/install-macos.sh | bash
  ```
  *(Or download `HACP-Field-v2.5.0-macos-arm64-py312.zip` from Releases.)*
- **Setup Manual (PDF)**: `CUSTOMER_INSTALL_GUIDE.pdf` (included inside the zip and attached to the release).

---


## 1. Automated Hardware & Driver Setup (Windows Instrument PC)

All Python libraries and hardware drivers are **automatically provisioned** by HACP on Windows 10/11 (64-bit) — no separate downloads are required when connected to the internet:

- **Camera & Motor Hardware Drivers (`Allied Vision Vimba X` + `PEAK-System PCAN-Basic`)**: When `Start_HACP.bat` detects missing physical camera or CAN motor drivers, press **`Enter` (`Y`)** at the startup prompt (or click **`INSTALL DRIVERS`** in the HACP window header / double-click **`Install_Hardware_Drivers.bat`** anytime) to download and silently install both drivers with a single Windows Administrator (UAC) confirmation. *(On an office/simulation laptop without hardware, press **`S`** to skip permanently and run in Simulation Mode.)*
- **Nanotec Motor Library (`nanotec_nanolib`)**: Pre-bundled inside HACP and installed offline automatically.
- **Omicron LuxX Laser (USB Serial)**: Windows 10/11 automatically assigns a `COMx` port when plugged in (shown at HACP startup; set in the **Configuration** tab if different from `COM6`).
- **Python 3.12 & Runtime Packages**: Automatically provisioned inside an isolated `.venv` on first launch. *(If corporate IT blocks PowerShell scripts, install 64-bit Python 3.12 manually from https://www.python.org/downloads/release/python-3128/ with **"Add python.exe to PATH"** checked.)*
- **PC Thermal Telemetry (`LibreHardwareMonitor`)**: Automatically downloaded into `drivers\LibreHardwareMonitor\`, configured for port `8085` + system-tray mode, and launched alongside HACP on Windows.

*(Optional offline fallback links for air-gapped PCs: Allied Vision Vimba X Win64 at https://www.alliedvision.com/en/products/software/vimba-x-sdk/ and PEAK-System Driver Setup at https://www.peak-system.com/quick/DrvSetup — place the downloaded `.exe`/`.zip` inside `drivers\` before running `Install_Hardware_Drivers.bat`.)*

---

## 2. Launching & Closing the Software

### Windows
1. Extract this `.zip` archive to a permanent folder with write permissions (for example `C:\HACP-Field\` — avoid running directly from inside an unextracted Zip preview window).
2. **Double-click `Start_HACP.bat`**.
   - On the very first launch, it creates `.venv\` and downloads Python packages (~1–2 minutes).
   - It runs a **Hardware & Driver Preflight Check** (`[OK]` / `[WARN]`) and opens the **HACP-PV Polarimeter** standalone desktop application window.
3. **To Close**: Simply click the **`X` (Close)** button on the HACP application window and confirm. This automatically powers down the laser, closes the shutter, releases motor/camera drivers, and stops the background server cleanly.

### macOS (Simulation / Testing / Inspection)
1. **Option A — One-Line Terminal Install (Recommended, skips browser Gatekeeper prompt)**:
   Paste in macOS Terminal to download and extract the latest release directly onto your Desktop:
   `curl -fsSL https://raw.githubusercontent.com/adelafrance/HACP-Software-Release/main/install-macos.sh | bash`
2. **Option B — Browser `.zip` Download**:
   Extract the `.zip` archive and double-click `Start_HACP.command`. *(If macOS Gatekeeper blocks the first launch of a browser download, click **Done**, open **System Settings → Privacy & Security**, scroll down, and click **Open Anyway**.)*
3. Double-click **`Start_HACP.command`** to open the standalone **HACP-PV Polarimeter** desktop window. In the **Configuration** tab, enable **Simulation Mode** to run virtualized sequences. Close the window (`Cmd + Q` or red close button) to shut down cleanly.

---

## 3. Data & Configuration Storage

All runtime databases, configuration overrides, and captured images are stored inside the `data/` folder next to `Start_HACP`:
- `data/user_config.json` — Saved UI settings (campaign name, COM port, exposure, sequences, Simulation Mode).
- `data/hacp_metadata.sqlite` — Measurement & telemetry database.
- `data/active/` — Raw polarimetric session image folders.

---

## 4. Updating to a Newer Version

Updates are automated and preserve your Python environment (`.venv/`) and local data (`data/`) without re-downloading packages:

1. **One-Click In-App Update (Recommended)**:
   - On launch, HACP automatically checks for newer releases. When an update is available, a highlighted **`UPDATE AVAILABLE`** pill appears in the top header bar (you can also click **`CHECK UPDATES`** in the header at any time).
   - Click the pill and confirm — HACP downloads the verified release, restarts the background server in ~5 seconds, and reloads the window automatically.
2. **Standalone / Offline Update (`Update_HACP`)**:
   - With HACP closed, double-click **`Update_HACP.bat`** (Windows) or **`Update_HACP.command`** (macOS) to download and install the latest release directly (or, if offline, automatically apply a newer `HACP-Field-*.zip` saved in your `Downloads` folder).
