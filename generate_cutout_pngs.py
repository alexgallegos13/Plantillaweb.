import rembg
import numpy as np
from PIL import Image

session = rembg.new_session('bria_rmbg')

images = [
    'Gemini_Generated_Image_1lqfp31lqfp31lqf',
    'Gemini_Generated_Image_5lks9v5lks9v5lks',
    'Gemini_Generated_Image_40cdoh40cdoh40cd',
    'Gemini_Generated_Image_sqz49osqz49osqz4'
]

target_w, target_h = 4096, 2372

for name in images:
    src_path = f"src/main/webapp/assets/images/platos/hero/{name}.jpeg"
    dst_path = f"src/main/webapp/assets/images/platos/hero/{name}.png"
    
    orig = Image.open(src_path).convert('RGB')
    orig_arr = np.array(orig)
    h, w = orig_arr.shape[:2]
    
    print(f"Processing cutout for {name} ({w}x{h})...")
    
    # 1. Run bria_rmbg on original
    cutout = rembg.remove(orig, session=session)
    cutout_arr = np.array(cutout)
    alpha = cutout_arr[:, :, 3].copy()
    
    # 2. Protection for special regions:
    # In sqz49osqz49osqz4, ensure girl face is 100% opaque
    if 'sqz49osqz49osqz4' in name:
        alpha[250:440, 1020:1160] = 255
        
    # In 1lqfp31lqfp31lqf, ensure floating items on the right (McDonald's bag, burger box, fries) are preserved
    if '1lqfp31lqfp31lqf' in name:
        # Check right side (x > 2100) where McDonald's bag is
        bag_mask = (orig_arr[:, :, 0] < 200) | (orig_arr[:, :, 1] < 190) | (orig_arr[:, :, 2] < 190)
        alpha[bag_mask & (np.arange(w) > 2000)[None, :]] = 255
        
    # 3. Keep original RGB 100% untouched
    # Where alpha is 0, set RGB to 255, 255, 255 so it's clean white
    final_rgba = np.zeros((h, w, 4), dtype=np.uint8)
    final_rgba[:, :, :3] = orig_arr
    final_rgba[:, :, 3] = alpha
    
    # Set fully transparent pixels RGB to white for clean previews
    transparent = (alpha == 0)
    final_rgba[transparent, 0] = 255
    final_rgba[transparent, 1] = 255
    final_rgba[transparent, 2] = 255
    
    pil_rgba = Image.fromarray(final_rgba, mode='RGBA')
    
    # 4. Upscale with Lanczos to 4096x2372 for Ultra HD / 8K presentation
    upscaled = pil_rgba.resize((target_w, target_h), Image.Resampling.LANCZOS)
    
    # Save optimized RGBA PNG
    upscaled.save(dst_path, format="PNG", optimize=True)
    print(f"  Saved {dst_path} successfully. Transparent ratio: {(np.array(upscaled)[:,:,3] == 0).mean()*100:.1f}%")

print("All 4 hero images successfully converted to PNG sin fondo (transparent background).")
