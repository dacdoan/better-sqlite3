# https://github.com/WiseLibs/better-sqlite3/blob/master/.github/workflows/build.yml
sudo apt install nodejs npm
sudo apt install gcc-10 g++-10
sudo update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-10 100 --slave /usr/bin/g++ g++ /usr/bin/g++-10 --slave /usr/bin/gcov gcov /usr/bin/gcov-10

git clone --depth=1 --branch v12.9.0 https://github.com/WiseLibs/better-sqlite3.git
cd better-sqlite3
npm install --ignore-scripts

# edit binding.gyp, add '-march=x86-64-v3' to cflags_cc

CFLAGS='-march=x86-64-v3' npx --no-install prebuild -r node -t 22.0.0 -t 24.0.0 --include-regex 'better_sqlite3.node$'
CFLAGS='-march=x86-64-v3' npm rebuild better-sqlite3 --build-from-source
