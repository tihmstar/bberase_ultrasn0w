#!/bin/bash
/cctools-port/usage_examples/ios_armv6_toolchain/target/bin/arm-apple-darwin11-clang \
  -framework IOKit \
  -arch armv6 \
  -mios-version-min=3 \
  -ffixed-r9 \
  -isysroot /cctools-port/usage_examples/ios_armv6_toolchain/target/SDK/iPhoneOS3.1.sdk \
  -o bberase \
  main.c 
ldid -Hsha1 -Cadhoc bberase
