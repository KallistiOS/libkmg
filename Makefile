# KallistiOS ##version##
#
# libkmg Makefile
# Copyright (c)2003 Megan Potter

TARGET = libkmg.a
OBJS = kmg.o
KOS_CFLAGS += -Iinclude

defaultall: create_kos_link $(OBJS) subdirs linklib

include $(KOS_BASE)/addons/Makefile.prefab

# creates the kos link to the headers
create_kos_link:
	rm -f $(KOS_PORTS)/include/kmg
	ln -s $(CURDIR)/include $(KOS_PORTS)/include/kmg
