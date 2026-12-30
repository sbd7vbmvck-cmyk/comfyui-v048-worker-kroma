FROM runpod/worker-comfyui:5.10.0-base

# Override at build time if you want a specific tag, e.g. --build-arg COMFYUI_TAG=v0.48.2
ARG COMFYUI_TAG=v0.48.2

WORKDIR /comfyui

# 1. Update ComfyUI to the requested release tag and install core requirements
RUN git fetch --all --tags \
    && git checkout "${COMFYUI_TAG}" \
    && pip install --no-cache-dir -r requirements.txt

# 2. Bake weights from separate Hugging Face repos into ComfyUI model folders
RUN mkdir -p models/diffusion_models models/loras models/text_encoders models/vae \
    && wget -q -O models/diffusion_models/kroma-v0.3.1-turbo-opd-int8-convrot.safetensors "https://huggingface.co/silveroxides/Kroma-Quant/resolve/main/kroma-v0.3.1-turbo-opd-int8-convrot.safetensors" \
    && wget -q -O models/text_encoders/qwen3vl_4b_int8_convrot.safetensors "https://huggingface.co/Comfy-Org/Krea-2/resolve/main/text_encoders/qwen3vl_4b_int8_convrot.safetensors" \
    && wget -q -O models/vae/qwen_image_vae.safetensors "https://huggingface.co/Comfy-Org/Krea-2/resolve/main/vae/qwen_image_vae.safetensors \
