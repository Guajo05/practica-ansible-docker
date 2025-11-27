# Usar Ubuntu 22.04 como imagen base
FROM ubuntu:22.04

# Evitar preguntas durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# Actualizar el sistema e instalar paquetes necesarios
RUN apt-get update && \
    apt-get install -y \
    openssh-server \
    sudo \
    iproute2 \
    net-tools \
    curl \
    wget \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Crear directorio para SSH
RUN mkdir -p /var/run/sshd

# Configurar SSH
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
RUN echo "PermitRootLogin yes" >> /etc/ssh/sshd_config

# Crear usuario ansible con contraseña
RUN useradd -m -s /bin/bash ansible && \
    echo 'ansible:ansible' | chpasswd && \
    usermod -aG sudo ansible

# Configurar sudo sin contraseña para ansible
RUN echo 'ansible ALL=(ALL) NOPASSWD: ALL' >> /etc/sudoers

# Configurar contraseña para root
RUN echo 'root:rootpassword' | chpasswd

# Exponer puerto SSH
EXPOSE 22

# Script de inicio mejorado
COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]