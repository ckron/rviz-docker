FROM osrf/ros:rolling-desktop

# for gnu screen
ENV SHELL /bin/bash

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    vim \
    screen

ARG USERNAME=dev
ARG USER_UID=800
ARG USER_GID=$USER_UID

RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && apt-get update \
    && apt-get install -y sudo \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

USER $USERNAME
WORKDIR /home/$USERNAME/

RUN mkdir ros2_ws