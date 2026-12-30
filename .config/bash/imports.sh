#!/usr/bin/env bash

# flyline is a loadable bash builtin, not an executable: the nixpkgs package only ships the library.
enable -f /run/current-system/sw/lib/libflyline.so flyline
