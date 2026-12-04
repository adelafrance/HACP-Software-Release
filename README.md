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


## 1. System Prerequisites (Windows Instrument PC)

Before connecting physical polarimeter hardware on a new Windows 10/11 (64-bit) PC, install the two vendor hardware drivers below. *(If you only want to run in **Simulation Mode** first, you can skip directly to Section 2.)*

### A. Allied Vision Camera Driver (Vimba X SDK)
1. Download **Vimba X SDK for Windows (64-bit)** from Allied Vision:
   https://www.alliedvision.com/en/products/software/vimba-x-sdk/
2. Run the installer with standard **Camera / USB3 Vision Driver + Python GenTL** options enabled.
3. Reboot Windows if prompted so the `GENICAM_GENTL64_PATH` environment variable and USB3 Vision driver register cleanly.

### B. PEAK-System CAN Bus Driver & Nanotec NanoLib (Motor Controllers)
1. **PEAK CAN Driver**: Download **PEAK-System Device Driver Setup (`PeakOemDrv.exe`)** and install with **PCAN-Basic** checked:
   https://www.peak-system.com/quick/DrvSetup
2. **Nanotec NanoLib Python Library**: Download the **NanoLib (Python)** `.zip` package for Windows from Nanotec:
   https://en.nanotec.com/products/9929-nanolib
   Leave the downloaded `nanolib_python_*.zip` in your Windows `Downloads` folder (or drop it into the `HACP-Field\drivers\` folder) — `Start_HACP.bat` automatically detects it and installs the matching Python 3.12 wheel on launch.

### C. Omicron LuxX Laser (USB Serial)
- Windows 10/11 automatically installs the USB-Serial COM port driver when the laser is plugged in. Note the assigned `COMx` port (shown automatically during HACP startup or in Windows Device Manager) and set it in the **Configuration** tab if different from `COM6`.

### D. LibreHardwareMonitor (Optional — PC CPU / RAM / SSD Thermal Telemetry)
- To enable PC thermal telemetry, download the latest **LibreHardwareMonitor** `.zip` from:
  https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases
- Simply leave `LibreHardwareMonitor-net472.zip` in your Windows `Downloads` folder (or drop it into `HACP-Field\drivers\`). On launch, `Start_HACP.bat` automatically extracts it, pre-configures its port `8085` web server and system-tray mode, and starts it alongside HACP! *(If omitted, HACP still operates normally without PC thermal readings.)*

### E. Python Runtime (Automatic or Manual)
- On first launch, `Start_HACP.bat` (Windows) or `Start_HACP.command` (macOS) automatically sets up an isolated `.venv` using **Python 3.12** and installs all required Python packages (requires internet access on the **first run only**).
- If your PC blocks PowerShell bootstrap scripts, install **Python 3.12 (64-bit)** manually from https://www.python.org/downloads/release/python-3128/ (check **"Add python.exe to PATH"**), then launch `Start_HACP.bat`.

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
