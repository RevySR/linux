#!/bin/sh

source ../../../../../.buildconfig
CEDAR_VE_DIR=${LICHEE_BSP_DIR}/drivers/ve/cedar-ve
makefile_path=${CEDAR_VE_DIR}/Makefile

sed -i 's|include $(srctree)/../../bsp/drivers/ve/cedar-ve/codec/$(LICHEE_CHIP)/Makefile|include $(srctree)/../../bsp/drivers/ve/cedar-ve/codecb/Makefile|g' "$makefile_path"

cp ${CEDAR_VE_DIR}/codecb/libcedarc/script/Makefile_rt-media ${LICHEE_BSP_DIR}/drivers/rt-media/Makefile
cp ${CEDAR_VE_DIR}/codecb/libcedarc/build/build_to_kernel/Makefile ${CEDAR_VE_DIR}/codecb/Makefile
cp ${CEDAR_VE_DIR}/codecb/libcedarc/build/build_to_kernel/release_ve_asm_to_kernel.py ${CEDAR_VE_DIR}/codecb/release_ve_asm_to_kernel.py
ln -fs ${CEDAR_VE_DIR}/codecb/libcedarc/include/vcodec_base.h ${LICHEE_BSP_DIR}/include/uapi/media/vcodec_base.h
ln -fs ${CEDAR_VE_DIR}/codecb/libcedarc/include/vencoder_base.h ${LICHEE_BSP_DIR}/include/uapi/media/vencoder_base.h
