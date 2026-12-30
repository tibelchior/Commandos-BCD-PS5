# The game this project builds. Sourced after pins.env by build.sh, the container steps and package-release.sh.
# Behind Enemy Lines has its own project (Commandos-PS5). SUFFIX keeps this build's folders apart from that one's
# in the Docker volume, which the two share.
GAME=btcod
TITLE_ID=PPSA94101 TITLE_NAME='Commandos: Beyond the Call of Duty'
EXE=coman_mp.exe RUN_EXE=coman_mp.exe ARCHIVE=WAR_MP.DIR EXE_SHA=513df4d9
SUFFIX=-btcod RELEASE=Commandos-BCD-PS5
