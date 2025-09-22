# Gazou OCR Screenshot Setup (Fedora / GNOME)

This guide sets up a **hotkey-based OCR workflow**: select an area on your screen, run OCR for Japanese/Chinese text, and copy it automatically to your clipboard. Works on dual monitors.

---

## 1. Install Dependencies

Open a terminal and run:

```bash
sudo dnf install gnome-screenshot ImageMagick wl-clipboard tesseract tesseract-langpack-jpn
```

* `gnome-screenshot` → area screenshot tool
* `ImageMagick` → image preprocessing (grayscale + resize)
* `wl-clipboard` → clipboard tool (Wayland)
* `tesseract` + `tesseract-langpack-jpn` → OCR engine + Japanese language pack

> For Chinese OCR, also install:

```bash
sudo dnf install tesseract-langpack-chi_sim
```

---

## 2. Install Gazou

Clone and build Gazou:

```bash
git clone --recursive https://github.com/kamui-fin/gazou.git
cd gazou
mkdir build
cd build
cmake ..
make
sudo make install
```

* Make sure you have `cmake`, `gcc-c++`, and `qt5-qtbase-devel` installed:

```bash
sudo dnf install cmake gcc-c++ qt5-qtbase-devel qt5-qtx11extras-devel
```
## 3. Put script in ~/bin/

Make it executable:

```bash
chmod +x ~/bin/gazou-screenshot.sh
```

> To use Chinese OCR, replace `-l jpn` with `-l chi_sim` or `-l jpn+chi_sim`.

---


## 4. Bind a Hotkey (GNOME)

1. Open **Settings → Keyboard → Custom Shortcuts**
2. Click **“+”**

   * Name: `Gazou OCR Screenshot`
   * Command:

     ```bash
     ~/bin/gazou-screenshot.sh
     ```
   * Shortcut: e.g., `Super+Shift+S`
3. Press the key combo → select area → text is copied automatically to your clipboard.

---

## 5. Usage

* Press your hotkey → select a screen area → OCR text is instantly available in clipboard.
* Works on dual monitors.
