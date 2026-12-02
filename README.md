# HACP-PV Polarimeter Operational Software (v2.5.0)

Standalone, ready-to-run customer distribution of the **HACP-PV Polarimeter Operational Dashboard & Hardware Controller**.

### Quick Download
👉 **[Download Latest Release (v2.5.0)](https://github.com/adelafrance/HACP-Software-Release/releases/latest)**
- **Windows 10/11 (x64)**: Download `HACP-Field-v2.5.0-windows-amd64-py312.zip`, extract all, and double-click `Start_HACP.bat`.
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

### D. LibreHardwareMonitor (PC CPU / RAM / SSD Thermal Telemetry)
1. Download the latest **LibreHardwareMonitor** `.zip` from:
   https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases
2. Extract to e.g. `C:\LibreHardwareMonitor\` and launch **`LibreHardwareMonitor.exe`** (approve Administrator prompt so hardware sensors can be read).
3. In the top menu bar, enable:
   - **Options → Remote Web Server → Run** *(listens locally on `http://localhost:8085`)*
   - **Options → Minimize To Tray** & **Options → Run On Windows Startup**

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
1. Extract the `.zip` archive.
2. **Double-click `Start_HACP.command`** (if macOS asks for confirmation the first time, right-click `Start_HACP.command` → **Open**).
3. The standalone **HACP-PV Polarimeter** desktop window will open automatically. In the **Configuration** tab, enable **Simulation Mode** to run full virtualized instrument sequences. Close the window (`Cmd + Q` or red close button) to shut down cleanly.

---

## 3. Data & Configuration Storage

All runtime databases, configuration overrides, and captured images are stored inside the `data/` folder next to `Start_HACP`:
- `data/user_config.json` — Saved UI settings (campaign name, COM port, exposure, sequences, Simulation Mode).
- `data/hacp_metadata.sqlite` — Measurement & telemetry database.
- `data/active/` — Raw polarimetric session image folders.

---

## 4. Updating to a Newer Version

Because your Python environment (`.venv/`) and local data (`data/`) live alongside the application files rather than inside `app/`, updating takes only a few seconds and does not require re-downloading Python packages:

1. **Close HACP**: Click the **`X` (Close)** button on the HACP application window so no files are in use.
2. **Extract the New Release**: Extract the updated `.zip` archive into a temporary folder (for example, inside `Downloads`).
3. **Copy Contents Into Your Existing Folder**: Open the newly extracted `HACP-Field` folder, select **the items inside it** (`app`, `bootstrap.py`, `requirements-customer.txt`, `Start_HACP`, `CUSTOMER_INSTALL_GUIDE.pdf`), and copy/paste them **into** your existing `HACP-Field` folder — click **Replace** when prompted.
   - *(macOS note: Copy the **items inside** `HACP-Field` into your existing `HACP-Field` folder rather than replacing the outer folder itself in Finder, so `data/` and `.venv/` remain untouched.)*
4. **Launch Normally**: Double-click `Start_HACP.bat` (Windows) or `Start_HACP.command` (macOS). Your saved settings, historical sessions, and `.venv` environment are preserved automatically.
