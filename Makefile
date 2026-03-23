#
# The top level Makefile from which all other Makefiles are called.
# It defines the source files and the targets for each platform.
#
export PROJ_NAME = rsa_sign_verify

export ROOT_BUILD_PATH = build

export NETTLE_PATH = nettle-4.0
export NETTLE_RELEASE = nettle_4.0_release_20260205

#
# Adjust the YOCTO tool path as required
#
export YOCTO_SDK_PATH = /hdb/MediaTek/Pumpkin/RITY-Scarthgap_v25.1_Jailhouse/mt8370-sdk

export SRCS = \
	rsa_sign_verify-nettle.c	\
	$(NETTLE_PATH)/bignum.c	\
	$(NETTLE_PATH)/bignum-random.c	\
	$(NETTLE_PATH)/der-iterator.c	\
	$(NETTLE_PATH)/der2rsa.c	\
	$(NETTLE_PATH)/gmp-glue.c	\
	$(NETTLE_PATH)/knuth-lfib.c	\
	$(NETTLE_PATH)/memxor.c	\
	$(NETTLE_PATH)/mini-gmp.c	\
	$(NETTLE_PATH)/pss.c	\
	$(NETTLE_PATH)/pss-mgf1.c	\
	$(NETTLE_PATH)/rsa.c	\
	$(NETTLE_PATH)/rsa-pss-sha256-sign-tr.c	\
	$(NETTLE_PATH)/rsa-pss-sha256-verify.c	\
	$(NETTLE_PATH)/rsa-sign.c	\
	$(NETTLE_PATH)/rsa-sign-tr.c	\
	$(NETTLE_PATH)/rsa-verify.c	\
	$(NETTLE_PATH)/sha256.c	\
	$(NETTLE_PATH)/sha256-compress-n.c \
	$(NETTLE_PATH)/sha256-meta.c \
	$(NETTLE_PATH)/write-be32.c


.PHONY: all host yocto_armv7 yocto_armv8 preloader nettle clean

all: host yocto_armv7 yocto_armv8 preloader

host: nettle
	@$(MAKE) -f Makefile.host all

yocto_armv7: nettle
	@$(MAKE) -f Makefile.yocto_armv7 all

yocto_armv8: nettle
	@$(MAKE) -f Makefile.yocto_armv8 all

preloader: nettle
	@$(MAKE) -f Makefile.preloader all

nettle:
	@if [ ! -d $(NETTLE_PATH) ]; then \
		echo "**** Getting $(NETTLE_RELEASE) ..."; \
		git clone https://github.com/gnutls/nettle.git -b $(NETTLE_RELEASE) $(NETTLE_PATH); \
		cd $(NETTLE_PATH); \
		git apply ../nettle-patches/0001-nettle_use_local_dyn_mem_management.patch; \
		cp ../nettle-patches/config.h .; \
		cp ../nettle-patches/version.h .; \
		cd ..; \
	fi

clean:
	@$(MAKE) -f Makefile.host clean
	@$(MAKE) -f Makefile.yocto_armv7 clean
	@$(MAKE) -f Makefile.yocto_armv8 clean
	@$(MAKE) -f Makefile.preloader clean
