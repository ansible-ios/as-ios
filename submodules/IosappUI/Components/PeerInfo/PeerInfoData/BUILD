load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "PeerInfoData",
    module_name = "PeerInfoData",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/IosappCore",
        "//submodules/AccountContext",
        "//submodules/PeerPresenceStatusManager",
        "//submodules/IosappStringFormatting",
        "//submodules/IosappPresentationData",
        "//submodules/PeerAvatarGalleryUI",
        "//submodules/IosappUIPreferences",
        "//submodules/IosappNotices",
        "//submodules/AccountUtils",
        "//submodules/DeviceAccess",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoVisualMediaPaneNode",
        "//submodules/PhotoResources",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoPaneNode",
        "//submodules/WebUI",
        "//submodules/TemporaryCachedPeerDataManager",
    ],
    visibility = [
        "//visibility:public",
    ],
)
