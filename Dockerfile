# Comece com a imagem oficial do Twenty
FROM twentycrm/twenty:latest

# Mude para o usuário administrador para poder instalar programas
USER root

# Atualize a lista de pacotes e instale as ferramentas de construção
RUN apt-get update && apt-get install -y \
    build-essential \
    python3 \
    libcairo2-dev \
    libpango1.0-dev \
    libjpeg-dev \
    libgif-dev \
    librsvg2-dev \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# Volte para o usuário padrão por segurança
USER node
