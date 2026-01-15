FROM runpod/worker-comfyui:5.5.1-base

# 1. Установка нод
RUN comfy node install --exit-on-fail \
    ComfyUI-GGUF@1.1.9 \
    --mode remote

# 2. Скачивание моделей
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/vae/ae.safetensors \
    --relative-path models/vae \
    --filename ae.safetensors && \
    comfy model download \
    --url https://huggingface.co/jayn7/Z-Image-Turbo-GGUF/resolve/main/z_image_turbo-Q3_K_M.gguf \
    --relative-path models/unet \
    --filename z_image_turbo-Q3_K_M.gguf && \
    comfy model download \
    --url https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/diffusion_models/z_image_turbo_bf16.safetensors \
    --relative-path models/diffusion_models \
    --filename z_image_turbo_bf16.safetensors && \
    comfy model download \
    --url https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/clip_l.safetensors \
    --relative-path models/text_encoders \
    --filename clip_l.safetensors

# 3. КОПИРОВАНИЕ моделей в правильную директорию!
RUN mkdir -p /runpod-volume/models/checkpoints \
    /runpod-volume/models/vae \
    /runpod-volume/models/clip && \
    cp /comfyui/models/diffusion_models/z_image_turbo_bf16.safetensors \
       /runpod-volume/models/checkpoints/ && \
    cp /comfyui/models/vae/ae.safetensors \
       /runpod-volume/models/vae/ && \
    cp /comfyui/models/text_encoders/clip_l.safetensors \
       /runpod-volume/models/clip/
