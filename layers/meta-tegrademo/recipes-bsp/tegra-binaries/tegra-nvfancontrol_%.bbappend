# NVIDIA defaults to the quiet profile, which holds the fan at 4000 RPM until
# the average of the CPU, GPU and SOC temperatures reaches 94 C.  A GPU-heavy
# load runs the GPU ~9 C hotter than that average, so the GPU throttles (at
# 99 C) before the fan speeds up.  The cool profile reaches full speed at an
# average of 70 C.
do_install:append() {
    sed -i 's/^\([[:space:]]*FAN_DEFAULT_PROFILE[[:space:]]\+\)quiet[[:space:]]*$/\1cool/' \
        ${D}${sysconfdir}/nvfancontrol.conf
    if ! grep -q '^[[:space:]]*FAN_DEFAULT_PROFILE[[:space:]]\+cool$' ${D}${sysconfdir}/nvfancontrol.conf; then
        bbfatal "Couldn't select the cool fan profile in nvfancontrol.conf"
    fi
}
