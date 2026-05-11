# AUTOMATIC1111 Stable Diffusion WebUI - Docker
# Uses Python 3.10 to avoid compatibility issues

FROM python:3.10-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    libgl1 \
    libglib2.0-0 \
    wget \
    curl \
    build-essential \
    libffi-dev \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Clone the webui repository
RUN git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui.git .

# Switch to dev branch to get the Stability-AI fork fix
RUN git switch dev && git pull

# Use the forked stablediffusion repo (Stability-AI original is gone)
ENV STABLE_DIFFUSION_REPO=https://github.com/w-e-w/stablediffusion.git
ENV STABLE_DIFFUSION_XL_REPO=https://github.com/w-e-w/generative-models.git
ENV K_DIFFUSION_REPO=https://github.com/crowsonkb/k-diffusion.git
ENV BLIP_REPO=https://github.com/salesforce/BLIP.git

# Create virtual environment
RUN python -m venv venv

# Upgrade pip in venv
RUN venv/bin/pip install --upgrade pip wheel setuptools packaging

# Pre-install torch CPU version to avoid issues
RUN venv/bin/pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

# Install CLIP manually first (needs --no-build-isolation)
RUN venv/bin/pip install ftfy regex tqdm && \
    venv/bin/pip install --no-build-isolation \
    https://github.com/openai/CLIP/archive/d50d76daa670286dd6cacf3bcd80b5e4823fc8e1.zip

# Install all requirements
RUN venv/bin/pip install -r requirements_versions.txt

# Pre-clone repositories so they don't fail at runtime
RUN venv/bin/python launch.py --skip-torch-cuda-test --no-half --exit || true

# Expose Gradio port
EXPOSE 7860

# Environment for runtime
ENV PYTHONUNBUFFERED=1
ENV GRADIO_SERVER_NAME=0.0.0.0
ENV COMMANDLINE_ARGS="--listen --skip-torch-cuda-test --no-half --port 7860"

# Run with CPU-appropriate flags
ENTRYPOINT ["venv/bin/python", "launch.py"]
CMD ["--listen", "--skip-torch-cuda-test", "--no-half", "--port", "7860"]
