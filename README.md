# Containerized Dials Build

This container encapsupates [DIALS](https://dials.github.io)
and [CCTBX](https://cci.lbl.gov/docs/cctbx/documentation_overview/).
The necessary pre-requisites are a current
[DIALS Linux installer](https://dials.github.io/installation.html)
and podman or docker.

## Installation

After downloading `dials-v3-25-0-linux-x86_64.tar.xz`,
build the container with

    podman build -f Dockerfile -t dials

then create a data directory to work with inside
the container,

    mkdir -p data

## Using

Run commands inside the container with

    bash run.sh <command to run in container>

Note that inside the container, your data appears at `/data`.

The file `bins.txt` contains a list of executables
available in the container.
