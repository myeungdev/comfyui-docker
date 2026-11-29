FROM pytorch/pytorch:2.5.1-cuda12.4-cudnn9-runtime
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir --upgrade torch torchvision torchaudio \
      --index-url https://download.pytorch.org/whl/cu128
WORKDIR /app
RUN git clone https://github.com/comfyanonymous/ComfyUI.git . \
 && pip install --no-cache-dir -r requirements.txt
EXPOSE 8188
CMD ["python", "main.py", "--listen", "0.0.0.0", "--port", "8188"]
