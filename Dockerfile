# Build a portable Jenkins image with some preinstalled plugins and Docker CLI
FROM jenkins/jenkins:lts

# run as root to install packages
USER root

# Install docker CLI (so container can invoke docker if socket is mounted)
RUN apt-get update && \
    apt-get install -y --no-install-recommends apt-transport-https ca-certificates curl gnupg lsb-release gnupg2 && \
    curl -fsSL https://download.docker.com/linux/debian/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/debian $(lsb_release -cs) stable" \
      > /etc/apt/sources.list.d/docker.list && \
    apt-get update && apt-get install -y --no-install-recommends docker-ce-cli && \
    rm -rf /var/lib/apt/lists/*

# Install plugins from plugins.txt
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli -f /usr/share/jenkins/ref/plugins.txt

# Copy init scripts (create admin user, basic security)
COPY init.groovy.d /usr/share/jenkins/ref/init.groovy.d

# ensure permissions are correct
RUN chown -R jenkins:jenkins /usr/share/jenkins/ref/init.groovy.d

# run as jenkins user (default)
USER jenkins

# Expose UI and agent ports
EXPOSE 8080 50000

