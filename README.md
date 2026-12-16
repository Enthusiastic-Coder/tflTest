# TFLTest desktop CMake build

From the root of a Git checkout, run `git submodule update --init --recursive`
to fetch the pinned dependencies. Source ZIPs omit the submodules.
The desktop target uses headers from `sdk` and compiles `qtstomp` directly.
The pinned QtStomp uses Qt 6's `QStringDecoder`. This build is desktop only.

Open CMakeLists.txt in Qt Creator, choose the desktop Qt 6 kit with the
matching compiler, then configure and build. For a Qt Creator run of the GUI,
set its working directory to the source checkout so its existing relative
`data/` paths resolve.

To stage a standalone Windows folder from a configured build, run the
following from the checkout, substituting your Qt Creator build directory
for `build`:

```powershell
cmake --build build --config Release
cmake --install build --config Release --prefix stage
```

The install step copies the EXE, deploys the selected Qt runtime, and copies
`data` and `openssl/win64` when those directories are present in the checkout.
Select Release when configuring a single-configuration generator such as Ninja.

## Background route refresh on Windows

Double-click `Refresh-TfL-Routes.bat` beside the staged executable. It starts
the bus-only download in the background. Under `bus-staging` beside the EXE,
check `tfl-route-download.log` for progress and `Routes/inbound/bus` and
`Routes/outbound/bus` for the text files. Repeat launches during a refresh
are ignored. No tracker checkout, backup or merge is involved.
CMake only deploys the launcher. It never starts a download.
