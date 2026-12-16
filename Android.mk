LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),itel-S681LN)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
