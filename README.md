# msi - miniSEED Inspector for OpenWRT and RutOS

Apache-2.0 License (http://www.apache.org/licenses/LICENSE-2.0)

Copyright (C) 2023 Chad Trabant, EarthScope Data Service

Copyright (C) 2025, 2026 Geoscope Team <geoscope-admin@ipgp.fr>

## Building

get the sdk, untar it, then cd to it

    ./scripts/feeds update -a
    make tools/install
    make toolchain/install

    cd feeds/packages/utils
    git clone https://github.com/czo-gs/msi-rutos
    cd ../../..
    ./scripts/feeds update -a
    ./scripts/feeds install msi-rutos
    make menuconfig

Then in `Utilities  --->` select msi-rutos `<*> msi-rutos`

    make package/msi-rutos/compile
    make package/index

opkg .ipk is a file like `bin/packages/arm_cortex-a7_neon-vfpv4/packages/msi-rutos_4.2.4-1_arm_cortex-a7_neon-vfpv4.ipk`

## Install by Releases

You can get the release here: https://github.com/czo-gs/msi-rutos/releases

Then copy this file to your router and install it:

    opkg install /tmp/msi-rutos_4.2.4-1_arm_cortex-a7_neon-vfpv4.ipk

## Original README

## msi - miniSEED Inspector

A general purpose tool for parsing miniSEED records.

### Documentation

For usage infromation see the [msi manual](doc/msi.md) in the
'doc' directory.

### Downloading and building

The [releases](https://github.com/earthscope/msi/releases) area
contains release versions.

In most environments a simple 'make' will build the program.

The CC and CFLAGS environment variables can be used to configure
the build parameters.

### License

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

[http://www.apache.org/licenses/LICENSE-2.0](http://www.apache.org/licenses/LICENSE-2.0)

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

Copyright (C) 2023 Chad Trabant, EarthScope Data Service
