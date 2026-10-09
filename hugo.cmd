@echo off
setlocal enabledelayedexpansion

::
:: hugo.cmd  -  zero-install, pinned, hash-verified Hugo launcher
::
:: Use:
::
::    hugo <cmd> <args>
::
:: On Windows the current directory is searched before PATH, so running
:: `hugo server` from this folder invokes this wrapper, forwarding all
:: arguments. Every Hugo command then works verbatim, and there is no global
:: Hugo install required: it is fetched and verified on-demand.
::
:: Directory layout after running:
::
::    .build\hugo\hugo.exe       The pinned binary. Repo-local and
::                               hash-verified, so the exact Hugo that built
::                               the site travels with the repo rather than
::                               depending on whatever is installed.
::
::    .build\hugo\hugo.version   Stamp recording the version and hash the
::                               cached exe was verified against.
::

::
:: Exact Hugo version plus the known-good SHA-256 of its release zip. The zip is
:: checked against the SHA-256 before anything is extracted or executed. To
:: upgrade Hugo, change both lines together; the script handles the swap.
::
:: The hash is the hugo_extended_<ver>_windows-amd64.zip entry from the
:: release's checksums.txt:
::    https://github.com/gohugoio/hugo/releases/tag/v<ver>
::
set "HUGO_VERSION=0.167.0"
set "HUGO_SHA256=b04cdf0ae9098fe093ea90e1bd778d21649d71f55914d267aa60aa80b59074e0"

::
:: %~dp0 is the directory THIS script lives in, with a trailing backslash.
:: Every path is built absolute from it, so the locations are identical no
:: matter which directory Hugo is invoked from.
::
set "BUILD_DIR=%~dp0.build\hugo"
set "HUGO_EXE=%BUILD_DIR%\hugo.exe"
set "HUGO_ZIP=%BUILD_DIR%\hugo.zip"
set "VERSION_FILE=%BUILD_DIR%\hugo.version"

::
:: Fast path: is the cached exe already the version we want?
::
::   no exe                      -> download it.
::   exe but no stamp file       -> unknown provenance, force re-download.
::   stamp matches version+hash  -> trust it, skip the network, run.
::   stamp differs               -> version/hash bump, fall through to upgrade.
::
:: The stamp stores both version and hash, so re-pinning the same version to a
:: corrected hash also triggers a fresh download.
::
if not exist "%HUGO_EXE%" goto :Download
if not exist "%VERSION_FILE%" goto :Upgrade
set /p CACHED_VERSION=<"%VERSION_FILE%"
if "%CACHED_VERSION%"=="%HUGO_VERSION% %HUGO_SHA256%" goto :Run

::------------------------------------------------------------------------------
:Upgrade
::------------------------------------------------------------------------------

echo Hugo version changed, upgrading to %HUGO_VERSION%...
del "%HUGO_EXE%" 2>nul

::------------------------------------------------------------------------------
:Download
::------------------------------------------------------------------------------

echo Downloading Hugo %HUGO_VERSION%...

::
:: Create the cache directory on first run.
::
if not exist "%BUILD_DIR%" mkdir "%BUILD_DIR%"
set "DOWNLOAD_URL=https://github.com/gohugoio/hugo/releases/download/v%HUGO_VERSION%/hugo_extended_%HUGO_VERSION%_windows-amd64.zip"

::
:: curl ships with Windows 10 1803 and later. Flags: -f fail on HTTP errors,
:: -L follow redirects (GitHub release assets redirect to a CDN), -S still show
:: errors while otherwise staying quiet.
::
curl -fLS -o "%HUGO_ZIP%" "%DOWNLOAD_URL%"

::
:: On any download failure: remove the partial file so a retry starts clean,
:: then abort.
::
if errorlevel 1 (
    echo ERROR: Failed to download Hugo from %DOWNLOAD_URL%
    del "%HUGO_ZIP%" 2>nul
    exit /b 1
)

::
:: Verify before extracting
:: Hash the freshly downloaded zip with certutil (ships with Windows). This runs
:: before anything inside it is extracted or executed, so a tampered or
:: corrupted download is caught and never launched.
::
echo Verifying SHA-256 hash...
set "ACTUAL_HASH="

::
:: certutil prints a header line, then the hash, then a footer. skip=1 drops the
:: header; we then keep only the first remaining line (the hash) and ignore the
:: footer via the "if not defined" guard.
::
for /f "skip=1 tokens=* delims=" %%h in ('certutil -hashfile "%HUGO_ZIP%" SHA256') do (
    if not defined ACTUAL_HASH set "ACTUAL_HASH=%%h"
)

::
:: certutil sometimes prints the digest with spaces between bytes; strip them.
::
set "ACTUAL_HASH=%ACTUAL_HASH: =%"

::
:: /i compares case-insensitively (certutil's hex case has varied by Windows
:: version). On mismatch, delete the bad zip and any stamp so nothing poisoned
:: stays cached, then abort.
::
if /i not "%ACTUAL_HASH%"=="%HUGO_SHA256%" (
    echo ERROR: SHA-256 hash mismatch!
    echo   Expected: %HUGO_SHA256%
    echo   Actual:   %ACTUAL_HASH%
    del "%HUGO_ZIP%" 2>nul
    del "%VERSION_FILE%" 2>nul
    exit /b 1
)
echo Hash verified OK.

::
:: Extract only hugo.exe from the verified zip. tar (bsdtar) ships with Windows
:: 10 1803 and later and reads zip archives natively. The zip is then discarded;
:: the stamp file is what records its provenance.
::
tar -xf "%HUGO_ZIP%" -C "%BUILD_DIR%" hugo.exe
if errorlevel 1 (
    echo ERROR: Failed to extract hugo.exe from %HUGO_ZIP%
    del "%HUGO_ZIP%" 2>nul
    del "%HUGO_EXE%" 2>nul
    exit /b 1
)
del "%HUGO_ZIP%" 2>nul

::
:: Write the stamp only after a clean verify and extract. There must be no space
:: before '>', or that space lands in the file and breaks the equality check on
:: the next run.
::
echo %HUGO_VERSION% %HUGO_SHA256%>"%VERSION_FILE%"

::------------------------------------------------------------------------------
:Run
::------------------------------------------------------------------------------

::
:: Hugo resolves everything relative to the site root, so always run from the
:: directory this script lives in. %* forwards every argument through
:: (build, server, new, ...).
::
pushd "%~dp0"
"%HUGO_EXE%" %*

::
:: Capture Hugo's exit code immediately (delayed expansion, because we set it
:: inside the pushd), restore the directory, then propagate the code so CI and
:: callers see the real pass/fail.
::
set "HUGO_EXIT=!errorlevel!"
popd
exit /b !HUGO_EXIT!
