# Temel imaj olarak hafif ve güncel Debian/Ubuntu kullanıyoruz
FROM ubuntu:22.04

# Etkileşimsiz kurulum için ortam değişkeni
ENV DEBIAN_FRONTEND=noninteractive

# Sistem araçlarını ve bağımlılıkları güncelleyip yüklüyoruz
RUN apt-get update && apt-get install -y \
    bash \
    nmap \
    curl \
    dnsutils \
    traceroute \
    openssl \
    jq \
    coreutils \
    python3 \
    figlet \
    iproute2 \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

# Çalışma dizinini ayarla
WORKDIR /app

# Betik dosyalarını container içine kopyala
COPY . /app

# Betiğe çalıştırılabilirlik izni ver
RUN chmod +x sec_panel.sh

# Konteyner başladığında doğrudan paneli çalıştır
ENTRYPOINT ["bash", "sec_panel.sh"]
