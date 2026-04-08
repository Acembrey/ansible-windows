podman build -t ansible-wheel-builder .
podman create --name wheel-export ansible-wheel-builder
podman cp wheel-export:/build/wheelhouse ./wheelhouse
podman cp wheel-export:/build/requirements.txt ./requirements.txt
podman rm wheel-export
