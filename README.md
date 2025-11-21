# Containerized Dials Build

This container encapsupates [DIALS](https://dials.github.io)
and [CCTBX](https://cci.lbl.gov/docs/cctbx/documentation_overview/).
The necessary pre-requisites are a current
[DIALS Linux installer](https://dials.github.io/installation.html)
and podman or docker.

## Installation

After downloading `dials-v3-25-0-linux-x86_64.tar.xz`,
build the container with

    podman build -f Dockerfile -t dials .

then create a data directory to work with inside
the container,

    mkdir -p data

## Using

Run commands inside the container with

    bash run.sh <command to run in container>

Note that inside the container, your data appears at `/data`.

The file `bins.txt` contains a list of executables
available in the container.

## Dockerfile.easybragg

This is a work in progress.  It currently fails to build
with error:

```
% podman build -f Dockerfile.easybragg -t easybragg .
...

make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/nanoBragg.dir/all] Error 2
In file included from /usr/src/easyBragg/simtbx_project/simtbx/diffBragg/src/diffBragg.h:4,
                 from /usr/src/easyBragg/simtbx_project/simtbx/diffBragg/src/diffBragg_cpu_kernel.cpp:1:
/usr/src/easyBragg/simtbx_project/simtbx/nanoBragg/nanoBragg.h:8:10: fatal error: scitbx/vec3.h: No such file or directory
    8 | #include <scitbx/vec3.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
make[2]: Leaving directory '/usr/src/easyBragg/build_ext'
```

indicating that some scitbx headers are missing.  Apparently
we need to use a more conda/source-like build than the pre-packaged
`dials-v3-25-0-linux-x86_64.tar.xz`.

## Dockerfile.streaming

This requires a copy of the (currently non-public)
dials-streaming package.  To get it, contact its author,
David Mittan-Moreau, and then

    git clone ssh://git@github.com/dwmoreau/dials_streaming

Although this installs the `dials_streaming` package, the installed
components might be incomplete.  For example,

```
% podman run --rm -i -v ./data:/data -t dials_streaming bash

root@c8170ac88644:/data# dials_streaming.nxmx_emulator
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
/usr/local/dials-v3-25-0/conda_base/bin/python: No module named dials_streaming.dev_tools.run_nxmx_emulator
root@c8170ac88644:/data# which dials_streaming.nxmx_emulator 
/usr/local/dials-v3-25-0/conda_base/bin/dials_streaming.nxmx_emulator
root@c8170ac88644:/data# cat /usr/local/dials-v3-25-0/conda_base/bin/dials_streaming.nxmx_emulator
#!/usr/bin/env bash
# Usage: mpiexec -n XX dials_streaming.pool [args]
exec libtbx.python -m dials_streaming.dev_tools.run_nxmx_emulator "$@"root@c8170ac88644:/data# which libtbx.python
/usr/local/dials-v3-25-0/build/bin/libtbx.python
root@c8170ac88644:/data# 
root@c8170ac88644:/data# python
Python 3.13.5 | packaged by conda-forge | (main, Jun 16 2025, 08:27:50) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import dials_streaming
>>> from dials_streaming import dev_tools
>>> dir(dev_tools)
['__doc__', '__file__', '__loader__', '__name__', '__package__', '__path__', '__spec__']
```
