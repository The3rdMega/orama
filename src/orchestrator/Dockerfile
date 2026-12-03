FROM node:16-bookworm-slim
LABEL application="Orama"
LABEL maintainer="University of Brasilia"
LABEL component="Orchestrator"
WORKDIR "/orchestrator/src"
RUN apt-get update && apt-get -y install curl --fix-missing grep unzip zip rsync && apt-get clean
RUN apt-get update && \
    apt-get install -y curl ca-certificates && \
    curl -sL https://aka.ms/InstallAzureCLIDeb | bash && \
    rm -rf /var/lib/apt/lists/*
RUN npm install terraform-latest@1.3.7
RUN ln -s /root/.terraform/terraform  /usr/local/bin/terraform
COPY src/package.json /orchestrator/src
RUN npm install
COPY . /orchestrator
ENTRYPOINT [ "node", "index.js" ]
