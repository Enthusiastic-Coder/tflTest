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

Run `Refresh-TfL-Routes.bat` in the writable staged folder. It starts
`TFLTest.exe --download-routes` in the background with that folder as its
working directory. Check `tfl-route-download.log` for progress and completion.
Files are saved under `Routes/<inbound or outbound>/<mode>/<line>.txt`.
The launcher returns immediately. The executable exits with 0 on success,
1 on route errors, 2 if it cannot acquire the lock or 3 if it cannot open the log.

The source already includes the changes in `tfl-background.patch`.
