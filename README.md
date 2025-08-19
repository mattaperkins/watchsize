# watchsize

A tiny terminal tool to **watch a file grow**.  
Shows the file’s size with **auto units** (KB/MB/GB/TB), a **coloured Unicode spinner** (**blocks by default**), and an **estimated transfer speed** (EMA-smoothed). Updates every **300 ms**. Handy for monitoring downloads, logs, captures, and copy jobs.

## Features
- 🔁 **Spinner while growing** — smooth Unicode **blocks** by default; falls back to ASCII if needed.
- 🎨 **Colour output** — auto-enabled on TTYs; disable with `--no-colour`.
- 📈 **Speed estimate** — bytes/sec converted to human units, **EMA-smoothed** over a configurable window.
- 🧠 **Smart behaviour** — shows **↻** when the file is **truncated/rotated**, then resumes.
- 🧰 **Zero dependencies** on Unix/macOS/Linux. Optional `colorama` on Windows for best colours.
- ⚙️ **Fast & light** — default refresh 300 ms; adjustable.

---

## Quick start

~~~bash
# Clone (or just copy the single script) and run:
python3 watchsize.py /path/to/your/file
~~~

Make it executable:

~~~bash
chmod +x watchsize.py
./watchsize.py /path/to/your/file
~~~

If you prefer an installed name:

~~~bash
sudo cp watchsize.py /usr/local/bin/watchsize
watchsize /path/to/your/file
~~~

---

## Requirements

- **Python 3.6+**
- (Windows only, optional) [`colorama`](https://pypi.org/project/colorama/) for reliable colour output:
  ~~~bash
  pip install colorama
  ~~~

---

## Usage

~~~text
usage: watchsize.py [-h] [-i INTERVAL] [--spinner {unicode,ascii,blocks}]
                    [--avg-seconds AVG_SECONDS] [--no-colour] [--no-color]
                    file

Display a file's size (auto units) and estimated speed, updating every 300ms
with a coloured spinner while growing.

positional arguments:
  file                    Path to the file to monitor

optional arguments:
  -h, --help              Show this help message and exit
  -i, --interval          Update interval in seconds (default: 0.3)
  --spinner               Spinner style: unicode | ascii | blocks
                          (default: blocks if Unicode supported, else ascii)
  --avg-seconds           EMA window in seconds for speed estimate (default: 3.0)
  --no-colour, --no-color Disable coloured output
~~~

### Examples

~~~bash
# Default: 300 ms updates, blocks spinner, colour on TTYs, 3 s EMA
watchsize /mnt/SAN/bigfile.iso

# Faster refresh and tighter speed averaging
watchsize -i 0.1 --avg-seconds 1 /tmp/capture.pcap

# Force ASCII spinner and no colour (e.g., dumb terminals/loggers)
watchsize --spinner ascii --no-colour /path/out.dat

# Prefer the braille spinner
watchsize --spinner unicode ~/Downloads/ubuntu.img
~~~

**Sample output (one line, updated in place):**
~~~text
bigfile.iso: 12.48 GB █ 96.31 MB/s
~~~
- Spinner advances **only while the file grows**.  
- When the file is **not growing**, you’ll see a subtle grey dot.  
- If the file is **truncated/rotated**, you’ll see **↻** briefly.

---

## How it works

- Size is obtained via `os.stat(path).st_size`.
- Speed is computed as an instantaneous **delta / time** and fed into an **Exponential Moving Average**:
  \[
  \text{EMA}_t = \alpha\cdot \text{inst}_t + (1-\alpha)\cdot \text{EMA}_{t-1},\quad \alpha=\frac{\text{interval}}{\text{avg\_seconds}}
  \]
- Unicode/colour capability is detected; falls back cleanly when unsupported.

---

## Troubleshooting

- **Type annotation error (`X | Y`)** on older Python: this repo uses `typing.Optional[...]` for compatibility with Python \< 3.10.
- **Weird symbols or boxes**: your locale/terminal may not support Unicode. Use `--spinner ascii` or set a UTF-8 locale (e.g., `LANG=en_AU.UTF-8`).
- **No colours on Windows**: install `colorama` or use a terminal that supports ANSI colours.
- **Slow terminals**: increase `-i` (e.g., `-i 0.5`) to reduce refresh frequency.

---

## Roadmap

- ETA and remaining time when a target size is provided.
- Byte counters since start and since last rotation.
- Inotify/FSEvents backends for wake-on-change (where available).

---

## Contributing

Issues and PRs welcome. Please keep changes small and focused; include a concise description and a before/after demo line if it affects output formatting.

---

## Licence

Add your preferred licence here (e.g., MIT, Apache-2.0, GPL-3.0). If you’re unsure, MIT is a good default for small utilities.

---

## Acknowledgements

Inspired by classic CLI progress indicators and modern Unicode spinners. Cheers for feature ideas and testing!

