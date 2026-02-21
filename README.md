# AFLNet-OT: A Greybox Fuzzer for Network Protocols
AFLNet-OT is a greybox fuzzer for ....

# Licences
AFLNet-OT is extension of [AFLNet](https://thuanpv.github.io/publications/AFLNet_ICST20.pdf) written and maintained by iTL Dev Group. For details on AFLNet, we refer to [README-AFLNet.md](README-AFL.md).

* **AFL**: [Copyright](https://github.com/aflsmart/aflsmart/blob/master/docs/README) 2013, 2014, 2015, 2016 Google Inc. All rights reserved. Released under terms and conditions of [Apache License, Version 2.0](https://www.apache.org/licenses/LICENSE-2.0).

* **AFLNet**: licensed under [Apache License, Version 2.0](https://www.apache.org/licenses/LICENSE-2.0).

## Quick Start and Tutorials
### 1. Download sourcecode
```bash
git clone https://github.com/itl-dev/aflnet-ot.git
cd aflnet-ot
```
### 2. Build project and enter the terminal
```bash
docker build -t aflnet-ot:1.0 .
docker run --name aflnet-ot -it aflnet-ot:1.0 /bin/bash
```
### 3. Setup Live555 server and client
Clone Live555 repository and move to the folder
```bash
cd $WORKDIR
git clone https://github.com/rgaufman/live555.git
cd live555
```
Checkout the buggy version of Live555
```bash
git checkout ceeb4f4
# Apply a patch. See the detailed explanation for the patch below
patch -p1 < $AFLNET/tutorials/live555/ceeb4f4.patch
```
Build them
```bash
./genMakefiles linux
make clean all
```
### 3. Start fuzzing
```bash
cd $WORKDIR/live555/testProgs
cp $AFLNET/tutorials/live555/sample_media_sources/*.* ./
afl-fuzz -d -i $AFLNET/tutorials/live555/in-rtsp -o out-live555 -N tcp://127.0.0.1/8554 -x $AFLNET/tutorials/live555/rtsp.dict -P RTSP -D 10000 -q 3 -s 3 -E -K -R ./testOnDemandRTSPServer 8554
```