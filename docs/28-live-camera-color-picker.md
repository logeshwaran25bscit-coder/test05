# Live Camera Color Picker

A live camera color picker lets users identify and save colors from the world around them using an on-device camera preview.

## Camera and Color Detection
- Request camera permission clearly and explain that color detection happens locally.
- Show a live preview with a centered targeting reticle.
- Sample the average color from a small region around the reticle to reduce noise.
- Update the detected color, hex value, RGB values, and closest common color name continuously.
- Pause the preview briefly to let the user capture a stable color when they tap.

## Captured Color Actions
- Let users copy the hex or RGB value with a confirmation message.
- Save the color to a personal palette or favorite list.
- Use the existing app palette tools to open the captured color for contrast and harmony suggestions.
- Add the source photo only when users explicitly choose to keep it.

## Accuracy and Accessibility
- Ignore or flag very dark, very bright, or low-confidence readings.
- Provide alternate ways to enter a color manually for low-light or restricted-camera environments.
- Offer accessible text labels for detected colors and sufficient contrast in the picker UI.
- Do not claim exact physical pigment values because lighting and device camera profiles affect readings.
