FROM pytorch/pytorch:2.12.0-cuda12.6-cudnn9-runtime

USER root

ARG UBUNTU_MIRROR=https://mirror.kaist.ac.kr/ubuntu

RUN find /etc/apt -type f \
    \( -name "*.list" -o -name "*.sources" \) \
    -exec sed -i \
    -e "s|http://archive.ubuntu.com/ubuntu|${UBUNTU_MIRROR}|g" \
    -e "s|https://archive.ubuntu.com/ubuntu|${UBUNTU_MIRROR}|g" \
    -e "s|http://security.ubuntu.com/ubuntu|${UBUNTU_MIRROR}|g" \
    -e "s|https://security.ubuntu.com/ubuntu|${UBUNTU_MIRROR}|g" \
    {} +
