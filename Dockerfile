FROM docker.io/manimcommunity/manim:v0.21.0

USER root
RUN pip install --no-cache-dir notebook

ARG NB_USER=manimuser
USER ${NB_USER}

COPY --chown=manimuser:manimuser . /manim
WORKDIR /manim
