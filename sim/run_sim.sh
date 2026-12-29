#!/usr/bin/env bash
# Rebuild the simulation; open GTKWave only if it isn't already running.
set -euo pipefail

# Work from the project root (this script lives in sim/)
cd "$(dirname "${BASH_SOURCE[0]}")/.."

iverilog -g2012 -s tb_top -o sim/sim.vvp \
    sim/tb_top.v sim/gowin_pll_stub.v src/rtl/*.v
vvp sim/sim.vvp

if pgrep -x gtkwave > /dev/null; then
    echo "Done. Reload in GTKWave with Ctrl+Shift+R."
else
    # Use the saved signal layout if there is one
    args=(sim/wave.vcd)
    [[ -f sim/tx.gtkw ]] && args+=(sim/tx.gtkw)
    nohup gtkwave "${args[@]}" > /dev/null 2>&1 &
    echo "GTKWave started."
fi

