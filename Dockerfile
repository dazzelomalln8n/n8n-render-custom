# Start with the official N8N image as our base
FROM n8nio/n8n:latest

# Switch to the 'root' superuser to install new software
USER root

# Use the system's package manager (apk) to install ffmpeg
# --no-cache makes the final image smaller
RUN apk add --no-cache ffmpeg

# Switch back to the standard, more secure 'node' user to run N8N
USER node
