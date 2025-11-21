#!/bin/bash

# this script inlines the environment setup
# done inside CONDA_PREFIX and cctbx.python.
# Thus, both the conda and python commands point
# to appropriate defaults.

source /usr/local/dials-v3-25-0/dials_env.sh
cd data
export CONDA_PREFIX=/usr/local/dials-v3-25-0/conda_base
export PATH="$CONDA_PREFIX/bin:$PATH"
for f in $CONDA_PREFIX/etc/conda/activate.d/*.sh; do
  source $f
done

unset PYTHONHOME
LC_ALL=en_US.UTF-8
export LC_ALL
LIBTBX_BUILD="/usr/local/dials-v3-25-0/build"
export LIBTBX_BUILD
LIBTBX_PYEXE_BASENAME="python"
export LIBTBX_PYEXE_BASENAME
LIBTBX_DISPATCHER_NAME="cctbx.python"
export LIBTBX_DISPATCHER_NAME

# work around broken library environments by setting absolute PYTHONPATH
# and LD_LIBRARY_PATH
SSL_CERT_FILE="$LIBTBX_BUILD/../conda_base/lib/python3.13/site-packages/certifi/cacert.pem"
export SSL_CERT_FILE
OPENBLAS_NUM_THREADS="1"
export OPENBLAS_NUM_THREADS
PYTHONPATH="$LIBTBX_BUILD/xia2/lib/python3.13/site-packages:$LIBTBX_BUILD/dials/lib/python3.13/site-packages:$LIBTBX_BUILD/dxtbx/lib/python3.13/site-packages:$LIBTBX_BUILD/../modules/cctbx_project:$LIBTBX_BUILD/../modules/xia2/src:$LIBTBX_BUILD/../modules/dials/src:$LIBTBX_BUILD/../modules:$LIBTBX_BUILD/../modules/dxtbx/src:$LIBTBX_BUILD/../modules/cctbx_project/boost_adaptbx:$LIBTBX_BUILD/lib:$LIBTBX_BUILD/../conda_base/lib/python3.13/site-packages"
LD_LIBRARY_PATH="$LIBTBX_BUILD/lib:$LIBTBX_BUILD/../conda_base/lib"
export LD_LIBRARY_PATH

PATH="$LIBTBX_BUILD/bin:$PATH"
export PATH
# ------------------------------------------------------------------------
# included from /usr/local/dials-v3-25-0/build/dispatcher_include_dials.sh
export DIALS="/usr/local/dials-v3-25-0"
export DIALS_VERSION=v3-25-0
export DIALS_ENVIRONMENT=1
export DIALS_MTYPE=intel-linux-2.6-x86_64

if [ "$PHENIX_GUI_ENVIRONMENT" = "1" ]; then
  if [ -z "$DISABLE_PHENIX_GUI" ]; then
    export BOOST_ADAPTBX_FPE_DEFAULT=1
    export BOOST_ADAPTBX_SIGNALS_DEFAULT=1
  fi
fi

if [ ! -z "$QB_PYTHONPATH" ]; then
  export PYTHONPATH=$PYTHONPATH:$QB_PYTHONPATH
fi
if [ ! -z "$QB_LD_LIBRARY_PATH" ]; then
  export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$QB_LD_LIBRARY_PATH
fi
if [ ! -z "$QB_DYLD_LIBRARY_PATH" ]; then
  export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:$QB_DYLD_LIBRARY_PATH
fi

/bin/sh -c "$@"
