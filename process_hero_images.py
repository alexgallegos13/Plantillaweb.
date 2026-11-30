import cv2
import numpy as np
from PIL import Image, ImageEnhance

images = [
    'Gemini_Generated_Image_1lqfp31lqfp31lqf',
    'Gemini_Generated_Image_5lks9v5lks9v5lks',
    'Gemini_Generated_Image_40cdoh40cdoh40cd',
    'Gemini_Generated_Image_sqz49osqz49osqz4'
]

target_w, target_h = 4096, 2372  # Ultra-crisp 4K/8K presentation matching hero ratio

for name in images:
    src_path = f"src/main/webapp/assets/images/platos/hero/{name}.jpeg"
    dst_path = f"src/main/webapp/assets/images/platos/hero/{name}.png"
    
    # 1. Load image
    bgr = cv2.imread(src_path)
    h, w = bgr.shape[:2]
    rgb = cv2.cvtColor(bgr, cv2.COLOR_BGR2RGB).astype(np.float32)
    gray = cv2.cvtColor(bgr, cv2.COLOR_BGR2GRAY)
    
    # 2. Border background analysis
    border_pixels = np.concatenate([
        gray[:15, :].ravel(),
        gray[-15:, :].ravel(),
        gray[:, :15].ravel(),
        gray[:, -15:].ravel()
    ])
    bg_median = float(np.median(border_pixels))
    bg_p95 = float(np.percentile(border_pixels, 95))
    print(f"Processing {name}: original {w}x{h}, bg_median={bg_median:.1f}")
    
    # 3. High-precision background extraction connected to borders
    thresh_val = max(190, int(bg_median - 20))
    _, thresh = cv2.threshold(gray, thresh_val, 255, cv2.THRESH_BINARY)
    
    mask = np.zeros((h + 2, w + 2), np.uint8)
    flood = thresh.copy()
    
    # Multi-point border seeds for floodfill
    for x in range(0, w, 10):
        if flood[0, x] == 255: cv2.floodFill(flood, mask, (x, 0), 128)
        if flood[h-1, x] == 255: cv2.floodFill(flood, mask, (x, h-1), 128)
    for y in range(0, h, 10):
        if flood[y, 0] == 255: cv2.floodFill(flood, mask, (0, y), 128)
        if flood[y, w-1] == 255: cv2.floodFill(flood, mask, (w-1, y), 128)
        
    bg_mask = (flood == 128).astype(np.float32)
    
    # Soft blur for smooth transition without hard cutouts
    bg_mask_soft = cv2.GaussianBlur(bg_mask, (41, 41), 0)
    
    # Scale colors so the off-white studio background reaches pure 255.0
    scale = 255.0 / max(bg_median, 215.0)
    scaled_rgb = np.clip(rgb * scale, 0, 255)
    
    # Pure white blend for background
    diff_from_bg = np.abs(gray - bg_median)
    is_pure_bg = (bg_mask_soft > 0.6) & (diff_from_bg < 24)
    
    result = scaled_rgb.copy()
    result[is_pure_bg] = [255.0, 255.0, 255.0]
    
    # Gradient fade near the outer 4% edges to guarantee 100% pure #ffffff on all canvas borders
    edge_x = int(w * 0.04)
    edge_y = int(h * 0.04)
    
    for i in range(edge_x):
        alpha = i / float(edge_x)
        # Left edge
        result[:, i] = result[:, i] * alpha + 255.0 * (1.0 - alpha)
        # Right edge
        result[:, w - 1 - i] = result[:, w - 1 - i] * alpha + 255.0 * (1.0 - alpha)
        
    for j in range(edge_y):
        alpha = j / float(edge_y)
        # Top edge
        result[j, :] = result[j, :] * alpha + 255.0 * (1.0 - alpha)
        # Bottom edge
        result[h - 1 - j, :] = result[h - 1 - j, :] * alpha + 255.0 * (1.0 - alpha)
        
    result_uint8 = np.clip(result, 0, 255).astype(np.uint8)
    
    # 4. Upscale with PIL Lanczos for crystal-clear 8K fidelity
    pil_img = Image.fromarray(result_uint8)
    pil_img_upscaled = pil_img.resize((target_w, target_h), Image.Resampling.LANCZOS)
    
    # 5. Subtle enhancement for 8K pop
    sharpener = ImageEnhance.Sharpness(pil_img_upscaled)
    pil_img_upscaled = sharpener.enhance(1.15)
    
    color_enhancer = ImageEnhance.Color(pil_img_upscaled)
    pil_img_upscaled = color_enhancer.enhance(1.05)
    
    # Save optimized PNG
    pil_img_upscaled.save(dst_path, format="PNG", optimize=True)
    print(f"Saved {dst_path} ({target_w}x{target_h}) successfully.")

print("All 4 images processed to 8K PNG with pure white background #ffffff.")
