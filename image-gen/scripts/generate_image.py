#!/usr/bin/env python3
"""
AI Image Generation & Editing Script
Uses Gemini Flash Image model via Google Generative AI protocol

Supports:
  - Text-to-image generation
  - Image-to-image editing (--input-image)
  - Multiple aspect ratios (16:9, 9:16, 1:1, etc.)
  - Multiple resolutions (standard, 2K, 4K)
  - API key via arg or env var
"""
import os
import sys
import json
import base64
import httpx
from pathlib import Path
from io import BytesIO

API_KEY = os.environ.get("IMAGE_GEN_API_KEY", "")
BASE_URL = os.environ.get("IMAGE_GEN_BASE_URL", "https://code.newcli.com/gemini")


def get_api_key(provided_key: str = None) -> str:
    """Get API key from argument first, then environment variable."""
    if provided_key:
        return provided_key
    key = os.environ.get("IMAGE_GEN_API_KEY", "")
    if not key:
        print("ERROR: IMAGE_GEN_API_KEY not set. Provide --api-key or set the env var.", file=sys.stderr)
        sys.exit(1)
    return key


def auto_detect_resolution(image_path: str) -> str:
    """Detect resolution tier from input image dimensions."""
    try:
        from PIL import Image as PILImage
        with PILImage.open(image_path) as img:
            max_dim = max(img.size)
            if max_dim >= 3000:
                return "4k"
            elif max_dim >= 1500:
                return "2k"
            else:
                return ""
    except Exception:
        return ""


def build_model_id(base_model: str, resolution: str, ratio: str) -> str:
    """Compose model ID from base, resolution, and ratio.

    Base: gemini-3.1-flash-image
    Resolution suffix: '' | '-2k' | '-4k'
    Ratio suffix: '' | '-16x9' | '-9x16' | '-3x2' | etc.
    """
    model = base_model
    if resolution:
        model = f"{model}-{resolution}"
    if ratio:
        model = f"{model}-{ratio}"
    return model


def encode_image_to_base64(image_path: str) -> tuple[str, str]:
    """Return (base64_data, mime_type) for an image file."""
    path = Path(image_path)
    suffix = path.suffix.lower()
    mime_map = {".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".png": "image/png",
                ".webp": "image/webp", ".gif": "image/gif"}
    mime_type = mime_map.get(suffix, "image/png")
    with open(image_path, "rb") as f:
        data = base64.b64encode(f.read()).decode("utf-8")
    return data, mime_type


def generate_image(
    prompt: str,
    model: str = None,
    output_path: str = None,
    input_image: str = None,
    resolution: str = "",
    ratio: str = "",
    api_key: str = None,
) -> str:
    """Generate or edit an image."""
    key = get_api_key(api_key)

    # Auto-detect resolution from input image if not explicitly set
    if input_image and not resolution:
        resolution = auto_detect_resolution(input_image)
        if resolution:
            print(f"Auto-detected resolution: {resolution} from input image", file=sys.stderr)

    # Build model ID if not explicitly given
    if not model:
        model = build_model_id("gemini-3.1-flash-image", resolution, ratio)

    url = f"{BASE_URL}/v1beta/models/{model}:generateContent"

    headers = {
        "Content-Type": "application/json",
        "x-goog-api-key": key,
    }

    # Build parts: image first (if editing), then text prompt
    parts = []
    if input_image:
        img_data, mime_type = encode_image_to_base64(input_image)
        parts.append({"inlineData": {"mimeType": mime_type, "data": img_data}})
        print(f"Editing image: {input_image}", file=sys.stderr)

    parts.append({"text": prompt})

    payload = {
        "contents": [{"parts": parts}],
        "generationConfig": {
            "responseModalities": ["IMAGE", "TEXT"],
            "responseMimeType": "text/plain",
        },
    }

    print(f"Model: {model}", file=sys.stderr)
    print(f"Prompt: {prompt[:120]}{'...' if len(prompt) > 120 else ''}", file=sys.stderr)

    try:
        with httpx.Client(timeout=120.0) as client:
            response = client.post(url, headers=headers, json=payload)
            response.raise_for_status()
            result = response.json()
    except Exception as e:
        print(f"ERROR: API call failed: {e}", file=sys.stderr)
        sys.exit(1)

    # Extract image from response
    candidates = result.get("candidates", [{}])
    resp_parts = candidates[0].get("content", {}).get("parts", []) if candidates else []

    image_data = None
    text_response = ""

    for part in resp_parts:
        if "inlineData" in part:
            image_data = part["inlineData"]
        elif "text" in part:
            text_response = part["text"]

    if not image_data:
        print(f"No image in response. Text: {text_response}", file=sys.stderr)
        sys.exit(1)

    # Decode image bytes
    img_bytes = base64.b64decode(image_data["data"])
    mime_type = image_data.get("mimeType", "image/png")
    ext = mime_type.split("/")[-1] if "/" in mime_type else "png"
    if ext == "jpeg":
        ext = "jpg"

    # Convert to PNG with proper color mode handling
    try:
        from PIL import Image as PILImage
        pil_img = PILImage.open(BytesIO(img_bytes))
        if pil_img.mode == "RGBA":
            # Composite onto white background
            bg = PILImage.new("RGB", pil_img.size, (255, 255, 255))
            bg.paste(pil_img, mask=pil_img.split()[3])
            pil_img = bg
        elif pil_img.mode != "RGB":
            pil_img = pil_img.convert("RGB")
        ext = "png"
        final_bytes = BytesIO()
        pil_img.save(final_bytes, "PNG")
        img_bytes = final_bytes.getvalue()
    except ImportError:
        pass  # PIL not available, save raw bytes

    # Determine output path
    if output_path:
        out_file = Path(output_path)
    else:
        import datetime
        ts = datetime.datetime.now().strftime("%Y-%m-%d-%H-%M-%S")
        out_file = Path.cwd() / f"{ts}-generated.{ext}"

    out_file.parent.mkdir(parents=True, exist_ok=True)
    out_file.write_bytes(img_bytes)
    print(f"Image saved to: {out_file}", file=sys.stderr)

    # Print path to stdout for consumption
    print(str(out_file))
    return str(out_file)


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Generate or edit images with Gemini Flash Image")
    parser.add_argument("prompt", nargs="?", help="Text prompt (positional, for backward compat)")
    parser.add_argument("--prompt", "-p", dest="prompt_flag", help="Text prompt (named arg)")
    parser.add_argument("--model", "-m", help="Full model ID (overrides --resolution and --ratio)")
    parser.add_argument(
        "--resolution", "-r",
        choices=["", "2k", "4k"],
        default="",
        help="Resolution tier: '' (standard), '2k', '4k'. Default: '' (standard)",
    )
    parser.add_argument(
        "--ratio",
        default="",
        help="Aspect ratio suffix, e.g. '16x9', '9x16', '1x1', '2x3', '3x2', '4x5'. Default: '' (square)",
    )
    parser.add_argument("--output", "-o", help="Output file path (default: timestamp-generated.png)")
    parser.add_argument("--input-image", "-i", help="Input image path for editing/modification")
    parser.add_argument("--api-key", "-k", help="API key (overrides IMAGE_GEN_API_KEY env var)")

    args = parser.parse_args()

    # Resolve prompt from positional or named arg
    prompt = args.prompt_flag or args.prompt
    if not prompt:
        parser.error("prompt is required (positional or --prompt)")

    generate_image(
        prompt=prompt,
        model=args.model,
        output_path=args.output,
        input_image=args.input_image,
        resolution=args.resolution,
        ratio=args.ratio,
        api_key=args.api_key,
    )
