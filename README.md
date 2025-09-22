# msi - miniSEED Inspector for OpenWRT and RUTX

Apache-2.0 License (http://www.apache.org/licenses/LICENSE-2.0)

Copyright (C) 2025 Geoscope Team <geoscope-admin@ipgp.fr>

## Building

get the sdk, untar it, then cd to it

    ./scripts/feeds update -a
    make tools/install
    make toolchain/install

    cd feeds/packages/utils
    git clone https://github.com/geoscopefr/msi-rutx
    cd ../../..
    ./scripts/feeds update -a
    ./scripts/feeds install msi-rutx
    make menuconfig

Then in `Utilities  --->` select msi-rutx `<*> msi-rutx`

    make package/msi-rutx/compile
    make package/index

opkg .ipk are here `bin/packages/.../packages`


# msi - miniSEED Inspector

A general purpose tool for parsing miniSEED records.

## Documentation

For usage infromation see the [msi manual](doc/msi.md) in the
'doc' directory.

## Downloading and building

The [releases](https://github.com/earthscope/msi/releases) area
contains release versions.

In most environments a simple 'make' will build the program.

The CC and CFLAGS environment variables can be used to configure
the build parameters.

## License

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
