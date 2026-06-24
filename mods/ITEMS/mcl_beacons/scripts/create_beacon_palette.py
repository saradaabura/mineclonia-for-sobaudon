"""
From the mcl_dyes palette of 16 colours, averages them in pairs to create the beacon beam palette
Arguments:
  Path to original dyes palette (should be 16x16 but only the top row of pixels is read)
  Path to write the output palette to
  Lerp factor (how much the last stained glass the beacon beam passes through should determine the colour).
    Should be in range [0, 1]

Requires the `pillow` and `numpy` python packages
"""
from PIL import Image
import numpy as np
import sys

if len(sys.argv) != 4:
    print("need three arguments: path to dyes palette (mcl_dyes/textures/mcl_dyes_palette.png); output path (mcl_beacons/textures/mcl_beacons_beam_palette.png); lerp factor")
    sys.exit(1)


dye_palette_path = sys.argv[1]
output_path = sys.argv[2]

# 0 means the second highest stained glass determines the colour, 1 means the highest
lerp_amount = float(sys.argv[3])

dye_palette = Image.open(dye_palette_path)

img = Image.open(dye_palette_path)
assert img.size == (16, 16), "input palette should be 16x16"
top_row = np.array(img, dtype=np.uint16)[0]
colour_columns = np.broadcast_to(top_row[None, :, :], (16, 16, 4)) # The colour of the last stained glass
colour_rows = np.broadcast_to(top_row[:, None, :], (16, 16, 4)) # The colour of the second last stained glass

output_data = colour_columns * (1 - lerp_amount) + colour_rows * lerp_amount
Image.fromarray(output_data.astype(np.uint8), "RGBA").save(output_path)

