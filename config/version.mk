# Copyright (C) 2024 droidless
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# droidless version stamping — modelled on vendor/arrow/config/version.mk.

DROIDLESS_MOD_VERSION := v15.0
DROIDLESS_BUILD_TYPE := UNOFFICIAL
DROIDLESS_BUILD_ZIP_TYPE := VANILLA

ifeq ($(DROIDLESS_BETA),true)
    DROIDLESS_BUILD_TYPE := BETA
endif

CURRENT_DEVICE := $(shell echo "$(TARGET_PRODUCT)" | cut -d'_' -f 2,3)

DROIDLESS_VERSION := droidless-$(DROIDLESS_MOD_VERSION)-$(CURRENT_DEVICE)-$(DROIDLESS_BUILD_TYPE)-$(shell date -u +%Y%m%d)-$(DROIDLESS_BUILD_ZIP_TYPE)

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.droidless.version=$(DROIDLESS_VERSION) \
    ro.droidless.releasetype=$(DROIDLESS_BUILD_TYPE) \
    ro.droidless.ziptype=$(DROIDLESS_BUILD_ZIP_TYPE) \
    ro.modversion=$(DROIDLESS_MOD_VERSION)

DROIDLESS_DISPLAY_VERSION := droidless-$(DROIDLESS_MOD_VERSION)-$(DROIDLESS_BUILD_TYPE)

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.droidless.display.version=$(DROIDLESS_DISPLAY_VERSION)
