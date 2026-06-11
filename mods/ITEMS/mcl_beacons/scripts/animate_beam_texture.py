"""
From a beacon beam texture, generate a vertical_frames animated texture
If the original texture has dimension w x h, the output dimension is w x h^2
Consists of h stacked copies of the original image, in which the rows of each are
shifted up by one from the previous to create a "rising" animation effect on the beacon beam
"""
from PIL import Image
import numpy as np
import sys

if len(sys.argv) != 3:
    print("Usage: python animate_beam_texture.py <input texture path> <output texture path>")
    sys.exit(1)

input_path = sys.argv[1]
output_path = sys.argv[2]

img = Image.open(input_path)
width, height = img.size
img_data = np.array(img)

output = Image.new("RGBA", (width, height**2))

frames = [
    np.roll(img_data, -shift, axis=0)  # shift rows up with wrapping
    for shift in range(height)
]

output_data = np.vstack(frames)
Image.fromarray(output_data).save(output_path)
