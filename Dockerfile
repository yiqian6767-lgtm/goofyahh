FROM debian:bookworm-slim


ENV DEBIAN_FRONTEND=noninteractive
ENV PORT=8080
ENV USER=lab
ENV HOME=/home/lab


# Base system + common utilities
RUN apt-get update \
&& apt-get install -y --no-install-recommends \
bash coreutils util-linux procps \
iproute2 net-tools dnsutils \
curl wget ca-certificates \
git vim nano less \
sudo man-db tzdata \
&& rm -rf /var/lib/apt/lists/*


# ttyd (web terminal)
ARG TTYD_VERSION=1.7.7
RUN wget -q -O /usr/local/bin/ttyd \
https://github.com/tsl0922/ttyd/releases/download/${TTYD_VERSION}/ttyd.x86_64 \
&& chmod +x /usr/local/bin/ttyd


# Create user
RUN useradd -m -s /bin/bash ${USER} \
&& echo "${USER} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USER}


# Persistent data directory
RUN mkdir -p /data/home \
&& chown -R ${USER}:${USER} /data


# Optional tools directory (scripts only; not auto-run)
COPY opt/tools /opt/tools
RUN chmod +x /opt/tools/*.sh


# Entrypoint
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh


EXPOSE 8080
CMD ["/usr/local/bin/entrypoint.sh"]
