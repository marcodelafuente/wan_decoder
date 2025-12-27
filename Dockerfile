# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.1-base

# install custom nodes into comfyui (first node with --mode remote to fetch updated cache)
# Could not resolve unknown_registry node: LoadLatent (no aux_id provided, skipping)
# Could not resolve unknown_registry node: VHS_VideoCombine (no aux_id provided, skipping)

# download models into comfyui
RUN comfy model download --url https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/Wan2_1_VAE_fp32.safetensors --relative-path models/vae --filename wan_2.1_vae_fp32.safetensors
# COPY input/ /comfyui/input/
