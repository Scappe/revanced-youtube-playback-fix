#!/usr/bin/env bash
# Ricompila il pacchetto .rvp interamente da sorgenti ufficiali, senza credenziali GitHub.
# Richiede: git, JDK 17 (JAVA_HOME) e Android SDK con platforms 34 e 36 (ANDROID_HOME).
# Uso: ./build.sh [cartella di lavoro]
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
WORK=${1:-$HERE/work}
export LC_ALL=C.UTF-8 ANDROID_SDK_ROOT=$ANDROID_HOME GRADLE_OPTS="-Dfile.encoding=UTF-8 -Dorg.gradle.daemon=false"
G=(--init-script "$HERE/local.init.gradle" -PgithubPackagesUsername=none -PgithubPackagesPassword=none --console=plain)
GH=https://github.com/ReVanced

get() { # url commit cartella
    git clone -q "$1" "$WORK/$3"
    git -C "$WORK/$3" checkout -q "$2"
    cd "$WORK/$3"
}
mkdir -p "$WORK"

get $GH/multidexlib2 v3.0.3.r3 multidexlib2
./gradlew --init-script "$HERE/local.init.gradle" publishToMavenLocal -x javadoc

# Revisione Apktool con l'API usata da revanced-patcher 22.0.0 (serve solo a compilare).
get $GH/Apktool 542b66cb Apktool
git apply "$HERE/apktool-fork-equivalent.patch"
./gradlew --init-script "$HERE/local.init.gradle" publishToMavenLocal -x :brut.apktool:apktool-cli:publishToMavenLocal

get $GH/revanced-patcher v22.0.0 revanced-patcher
./gradlew "${G[@]}" publishToMavenLocal

get $GH/revanced-patches-gradle-plugin v1.0.0-dev.10 revanced-patches-gradle-plugin
./gradlew "${G[@]}" publishToMavenLocal

# dev del 21/12/2026 (contiene !7005 e !7006) + !7018 + !7002 parziale.
get https://gitlab.com/ReVanced/revanced-patches.git 23d8c667f revanced-patches
git apply "$HERE/playback-fix.patch"
./gradlew "${G[@]}" -Dorg.gradle.jvmargs="-Xmx6g -Dfile.encoding=UTF-8" :patches:buildAndroid
sha256sum "$WORK"/revanced-patches/patches/build/libs/*.rvp
