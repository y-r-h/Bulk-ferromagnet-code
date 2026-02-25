#!/bin/bash

#export LDFLAGS="-L/opt/homebrew/opt/lapack/lib"
#export CPPFLAGS="-I/opt/homebrew/opt/lapack/include"
#g++ $LDFLAGS $CPPFLAGS -o mag.v6.o mag.v6.cpp -llapacke

#g++ -std=c++17 bulk.cpp -o bulk

/opt/homebrew/opt/llvm/bin/clang++ -std=c++11 -fopenmp -O3 -o bulk_fm bulk_fm.cpp
