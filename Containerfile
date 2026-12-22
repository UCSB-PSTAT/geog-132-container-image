FROM registry.cloud.college.ucsb.edu/ucsb/jupyter-base:latest

MAINTAINER LSIT Systems <lsitops@lsit.ucsb.edu>

USER root

RUN apt update -qq && \
    apt upgrade -y && \
    apt install -y unzip && \
    apt-get clean

RUN mamba install -y netcdf4 matplotlib numpy gdal pandas && \
    mamba update -y sqlite && \
    mamba clean --all -y && \
    chown -R $NB_USER:$NB_GID /home/jovyan

USER $NB_USER
