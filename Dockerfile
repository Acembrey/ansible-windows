FROM docker.io/redhat/ubi8

RUN dnf -y update && \
    dnf -y install \
        python3.12 \
        python3.12-devel \
        gcc \
        krb5-devel \
        krb5-workstation \
        tar \
        gzip \
        findutils && \
    dnf clean all && \
    rm -rf /var/cache/dnf

WORKDIR /build

COPY requirements.txt /build/requirements.txt

RUN python3.12 -m venv /opt/venv && \
    /opt/venv/bin/pip install --upgrade pip wheel setuptools && \
    /opt/venv/bin/pip wheel -r /build/requirements.txt --wheel-dir /build/wheelhouse

CMD ["/bin/bash"]
