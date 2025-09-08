FROM jenkins/jenkins:lts-jdk17
USER root
ARG TF_VERSION=1.8.6
RUN apt-get update && apt-get install -y curl unzip python3-pip bsdtar git && rm -rf /var/lib/apt/lists/*  && curl -fsSL https://releases.hashicorp.com/terraform/${TF_VERSION}/terraform_${TF_VERSION}_linux_amd64.zip  | bsdtar -xOf - > /usr/local/bin/terraform && chmod +x /usr/local/bin/terraform  && python3 -m pip install --no-cache-dir ansible==9.7.0  && bash -c "$(curl -L https://raw.githubusercontent.com/oracle/oci-cli/master/scripts/install/install.sh)" -- -AcceptAllDefaults  && ln -s /root/bin/oci /usr/local/bin/oci
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt
USER jenkins
