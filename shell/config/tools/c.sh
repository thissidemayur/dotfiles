# ========================
# tools/c.sh — C and C++ Development
# ========================
# PURPOSE : C/C++ compiler aliases and build helpers.
# YOUR SETUP: gcc and g++ available on Fedora
# WHY SEPARATE FILE: C/C++ build workflows differ completely from
#   interpreted languages. Compiler flags, CMake, and debugging
#   tools all belong together in one place.
# ========================

command -v gcc > /dev/null 2>&1 || return 0

# --- Compiler version checks ---
alias ccv='gcc --version'
alias cppv='g++ --version'
alias gdbv='gdb --version'

# --- Quick compile aliases ---
# cc  : compile C file
# cpp : compile C++ file
# WHY -Wall -Wextra: enables all warnings — you want to know about
#   potential bugs at compile time, not at 3am in production
# Usage: cc main.c -o myapp
#        cpp main.cpp -o myapp
alias cc='gcc -Wall -Wextra'
alias cpp='g++ -Wall -Wextra -std=c++17'

# --- Debug vs Release builds ---
# ccdebug  : compile with debug symbols (for gdb)
# ccrelease: compile with optimizations (for production)
alias ccdebug='gcc -Wall -Wextra -g -O0'
alias ccrelease='gcc -Wall -O2'
alias cppdebug='g++ -Wall -Wextra -g -O0 -std=c++17'
alias cpprelease='g++ -Wall -O2 -std=c++17'

# --- CMake workflow ---
# WHY CMAKE: for any project beyond a single file, CMake manages
#   build configuration across platforms and compilers
# mkdebug  : configure debug build in ./build/
# mkrelease: configure release build in ./build/
# mkbuild  : actually compile after cmake configure
# mkclean  : remove build directory
alias mkdebug='cmake -B build -DCMAKE_BUILD_TYPE=Debug'
alias mkrelease='cmake -B build -DCMAKE_BUILD_TYPE=Release'
alias mkbuild='cmake --build build'
alias mkclean='rm -rf build/'

# --- crun: compile and run a single C file immediately ---
# WHY: for quick scripts and LeetCode style problems you just want
#   to compile and run without setting up a full project
# Usage: crun main.c
#        crun solution.c
crun() {
  local file="${1:?Usage: crun <file.c>}"
  local out="/tmp/$(basename "$file" .c)"
  gcc -Wall -Wextra "$file" -o "$out" && "$out"
}

# --- cpprun: compile and run a single C++ file ---
# Usage: cpprun main.cpp
cpprun() {
  local file="${1:?Usage: cpprun <file.cpp>}"
  local out="/tmp/$(basename "$file" .cpp)"
  g++ -Wall -Wextra -std=c++17 "$file" -o "$out" && "$out"
}

# --- valgrind: memory leak detection ---
# WHY: C/C++ has manual memory management — leaks and corruption are common
# Usage: memcheck ./myapp
alias memcheck='valgrind --leak-check=full --show-leak-kinds=all'
