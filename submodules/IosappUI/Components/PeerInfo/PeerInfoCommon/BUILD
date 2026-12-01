load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "PeerInfoCommon",
    module_name = "PeerInfoCommon",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AccountContext",
        "//submodules/AnimatedStickerNode",
        "//submodules/AppBundle",
        "//submodules/AsyncDisplayKit",
        "//submodules/AvatarNode",
        "//submodules/ChatListUI",
        "//submodules/ConfettiEffect",
        "//submodules/ContextUI",
        "//submodules/Display",
        "//submodules/InviteLinksUI",
        "//submodules/PresentationDataUtils",
        "//submodules/IosappUI/Components/SendInviteLinkScreen",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/IosappAnimatedStickerNode",
        "//submodules/IosappCore",
        "//submodules/IosappPresentationData",
        "//submodules/IosappStringFormatting",
        "//submodules/UndoUI",
    ],
    visibility = [
        "//visibility:public",
    ],
)
