FILESEXTRAPATHS:prepend := "${THISDIR}/linux-yocto-6.18/:"

SRC_URI:append:tegra = " \
    file://config_xfs.cfg \
    file://config_sctp.cfg \
    file://uvc.cfg \
    file://config_rt_sched.cfg \
    file://config_no_yaffs.cfg \
    file://config_trim.cfg \
    file://config_boot_drivers.cfg \
    file://config_btf.cfg \
    file://config_tracers.cfg \
    file://config_rtc.cfg \
    file://0002-io_uring-don-t-trust-an-earlier-task_work-add-to-wak.patch \
    file://0003-io_uring-bound-the-number-of-released-rings-waiting-.patch \
    file://0004-io_uring-futex-return-a-wait-s-data-to-the-cache-whe.patch \
    file://0025-media-uvcvideo-Copy-URB-data-on-the-stream-s-own-thr.patch \
    file://0026-media-uvcvideo-Allow-limiting-the-bandwidth-MJPEG-st.patch \
"

# Fragments in SRC_URI are merged before KERNEL_FEATURES, and meta-tegra's
# features turn sound (cfg/tegra.cfg) and Bluetooth (jetson-devkit.scc) back
# on.  Listing the fragments as features as well merges them again after those.
KERNEL_FEATURES:append:tegra = " config_trim.cfg config_boot_drivers.cfg config_btf.cfg config_tracers.cfg config_rtc.cfg"

# Our own kernel-meta: features listed here are applied after meta-tegra's.
SRC_URI:append:tegra = " file://frc-kmeta;type=kmeta;destsuffix=frc-kmeta"
KERNEL_FEATURES:append:tegra = " features/frc/bpmp-debugfs-async.scc features/frc/tegra186-timer-kexec.scc"

# config_btf.cfg: CONFIG_DEBUG_INFO_BTF depends on CONFIG_PAHOLE_VERSION, which
# Kconfig reads from pahole.  linux-yocto.inc makes pahole available and stops
# passing PAHOLE=false to make only when KERNEL_DEBUG is "True".
KERNEL_DEBUG = "True"

# Newer than the 6.18.52 oe-core 6.0.4 has: 6.18.67 is the newest
# linux-yocto 6.18.  meta-tegra's patch queue moves with it, to the one
# refreshed against 6.18.67.
LINUX_VERSION = "6.18.67"
SRCREV_machine = "ff53f64fb1121a108c81bb88d47300c9cc933f48"
SRCREV_meta = "a14d65380334342cbf01ce4760fbad03569a85a3"
SRCREV_tegrameta = "34c7a6a2b81ba7035612a2fee040c60a7acf1eb1"
