# Docker gcloud-pulumi

A lightweight Alpine-based Docker image that includes both Google Cloud CLI (gcloud) and Pulumi CLI tools.

## Features

- **Base Image**: Alpine Linux (lightweight and secure)
- **Google Cloud CLI**: Latest stable version for cloud operations
- **Pulumi CLI**: Latest stable version for infrastructure as code
- **Automated Builds**: Weekly scheduled builds to keep tools updated
- **Multi-architecture**: Supports x86_64 architecture

## Quick Start

### Pull the image

```bash
docker pull ghcr.io/lihram/docker-gcloud-pulumi:latest
```

### Run interactive shell

```bash
docker run -it --rm ghcr.io/lihram/docker-gcloud-pulumi:latest
```

### Run specific commands

```bash
# Check gcloud version
docker run --rm ghcr.io/lihram/docker-gcloud-pulumi:latest gcloud version

# Check pulumi version
docker run --rm ghcr.io/lihram/docker-gcloud-pulumi:latest pulumi version

# List gcloud components
docker run --rm ghcr.io/lihram/docker-gcloud-pulumi:latest gcloud components list
```

## Usage Examples

### Google Cloud Authentication

```bash
# Run with volume mount for persistent auth
docker run -it --rm \
  -v ~/.config/gcloud:/home/appuser/.config/gcloud \
  ghcr.io/lihram/docker-gcloud-pulumi:latest

# Inside container, authenticate
gcloud auth login
gcloud config set project your-project-id
```

### Pulumi Operations

```bash
# Run with your Pulumi project mounted
docker run -it --rm \
  -v $(pwd):/workspace \
  -v ~/.pulumi:/home/appuser/.pulumi \
  ghcr.io/lihram/docker-gcloud-pulumi:latest

# Inside container, run Pulumi commands
pulumi stack init dev
pulumi up
```

### CI/CD Usage

```yaml
jobs:
  deploy:
    runs-on: ubuntu-latest
    container:
      image: ghcr.io/lihram/docker-gcloud-pulumi:latest
    steps:
      - uses: actions/checkout@v4
      - name: Deploy with Pulumi
        run: |
          pulumi stack select dev
          pulumi up --yes
        env:
          PULUMI_ACCESS_TOKEN: ${{ secrets.PULUMI_ACCESS_TOKEN }}
          GOOGLE_CREDENTIALS: ${{ secrets.GOOGLE_CREDENTIALS }}
```

## Image Details

### Installed Tools

- **gcloud CLI**: Google Cloud command-line interface
- **pulumi CLI**: Infrastructure as Code tool
- **git**: Version control system
- **python3**: Python runtime (required by both tools)
- **curl**: HTTP client for downloads
- **bash**: Shell environment
- **openssh-client**: SSH client for remote operations

### Environment Variables

- `GCLOUD_VERSION`: Version of Google Cloud CLI installed
- `PULUMI_VERSION`: Version of Pulumi CLI installed
- `PATH`: Includes paths to both CLI tools

### User Configuration

The image runs as a non-root user (`appuser`) for security:
- UID: 1000
- GID: 1000
- Home: `/home/appuser`
- Working directory: `/workspace`

## Building Locally

```bash
git clone https://github.com/lihram/docker-gcloud-pulumi.git
cd docker-gcloud-pulumi
docker build -t gcloud-pulumi .
```

## Testing

Run the included test script:

```bash
docker run --rm ghcr.io/lihram/docker-gcloud-pulumi:latest ./test.sh
```

## Automated Updates

This image is automatically rebuilt weekly via GitHub Actions to ensure:
- Latest security updates from Alpine base image
- Updated versions of installed tools when available
- Fresh package indexes and dependencies

The CI/CD pipeline:
- Builds on every push to main branch
- Creates test builds for pull requests
- Schedules weekly builds every Sunday at 2 AM UTC
- Publishes to GitHub Container Registry (ghcr.io)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test the build locally
5. Submit a pull request

## License

This project is open source and available under the MIT License.

## Support

For issues related to:
- **Docker image**: Open an issue in this repository
- **Google Cloud CLI**: See [gcloud documentation](https://cloud.google.com/sdk/docs)
- **Pulumi CLI**: See [Pulumi documentation](https://www.pulumi.com/docs/)