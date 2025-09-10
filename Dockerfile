FROM alpine:3.19

# Set environment variables
ENV GCLOUD_VERSION=458.0.1
ENV PULUMI_VERSION=3.96.2
ENV PATH="/usr/local/google-cloud-sdk/bin:${PATH}"

# Install system dependencies
RUN apk update && \
    apk add --no-cache \
    bash \
    curl \
    python3 \
    py3-pip \
    ca-certificates \
    git \
    openssh-client \
    tar \
    gzip \
    && ln -sf python3 /usr/bin/python

# Install Google Cloud CLI
RUN curl -O https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-cli-${GCLOUD_VERSION}-linux-x86_64.tar.gz \
    && tar -xzf google-cloud-cli-${GCLOUD_VERSION}-linux-x86_64.tar.gz -C /usr/local \
    && /usr/local/google-cloud-sdk/install.sh --quiet \
    && rm google-cloud-cli-${GCLOUD_VERSION}-linux-x86_64.tar.gz

# Install Pulumi CLI
RUN curl -fsSL https://get.pulumi.com | sh \
    && mv /root/.pulumi/bin/pulumi /usr/local/bin/pulumi \
    && rm -rf /root/.pulumi

# Create a non-root user
RUN addgroup -g 1000 appuser && \
    adduser -D -u 1000 -G appuser appuser

# Set working directory
WORKDIR /workspace

# Copy test script
COPY test.sh /usr/local/bin/test.sh
RUN chmod +x /usr/local/bin/test.sh

# Switch to non-root user
USER appuser

# Verify installations
RUN gcloud version && pulumi version

# Default command
CMD ["/bin/bash"]