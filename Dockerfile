FROM alpine:3.24

LABEL "com.github.actions.name"="tf-cloud-var-set"
LABEL "com.github.actions.description"="Add/update variable in a Terraform Cloud Workspace"
LABEL "com.github.actions.icon"="refresh-cw"
LABEL "com.github.actions.color"="green"

LABEL version="1.0.6"
LABEL maintainer="FlowCore AI Ltd. <info@flowcore.ai>"

RUN apk update && apk add --no-cache jq=1.8.2-r0 curl=8.23.0-r0

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]

# ENTRYPOINT ["/entrypoint.sh"]
