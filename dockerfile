FROM node:18-slim

# Install dependencies
RUN apt-get update && apt-get install -y \
    python3 python3-pip python3-venv build-essential libmagic1 \
    && rm -rf /var/lib/apt/lists/*

# Install rembg (pakai opsi bypass PEP 668)
RUN pip3 install --break-system-packages rembg

# Buat folder kerja
WORKDIR /app

# Copy package.json & install dependencies
COPY package.json ./
RUN npm install --production

# Copy semua file
COPY . .

# Buat folder uploads
RUN mkdir -p uploads

EXPOSE 3001
CMD ["npm", "start"]
