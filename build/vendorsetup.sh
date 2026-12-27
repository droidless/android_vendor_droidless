# droidless build helpers — sourced by build/envsetup.sh via vendor/*/vendorsetup.sh

function mka() {
    m "$@"
}

function droidless() {
    if lunch droidless_x86_64-$1; then
        mka bacon
    else
        echo "Lunch failed!"
        return 1
    fi
    return $?
}

export ANDROID_BUILD_TOP=$(gettop)
