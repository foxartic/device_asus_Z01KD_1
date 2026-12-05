#
# Copyright (C) 2017-2020, 2026 The LineageOS Project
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
#

# One product serves LineageOS 18.1 and crDroid 11 alike: both ship the same
# vendor/lineage tree, and crDroid needs the lineage_* prefix in the lunch
# target to derive its build name and version string. The ROM itself comes from
# whichever vendor/lineage the manifest checked out, not from here.
PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/lineage_Z01KD_1.mk

COMMON_LUNCH_CHOICES := \
    lineage_Z01KD_1-userdebug \
    lineage_Z01KD_1-eng
