FROM quay.io/argoproj/argocd:v3.0.12

USER root

RUN apt-get update && apt-get install -y curl gnupg \
 && curl -L -o /usr/local/bin/sops https://github.com/mozilla/sops/releases/latest/download/sops-v3.7.1.linux \
 && chmod +x /usr/local/bin/sops \
 && apt-get clean && rm -rf /var/lib/apt/lists/*

USER argocd
