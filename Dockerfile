# Start with the official Jenkins LTS image
FROM avneet_jenkins:latest

# Switch to root to install Terraform
USER root

# Install Terraform from HashiCorp's official repository
RUN apt-get update && \
    apt-get install -y wget gnupg && \
    wget -O- https://apt.releases.hashicorp.com/gpg | \
    gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com trixie main" \
    > /etc/apt/sources.list.d/hashicorp.list && \
    apt-get update && \
    apt-get install -y terraform && \
    rm -rf /var/lib/apt/lists/*

# Switch back to the Jenkins user
USER jenkins