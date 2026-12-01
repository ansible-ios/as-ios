load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "ContextControllerImpl",
    module_name = "ContextControllerImpl",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AccountContext",
        "//submodules/IosappUI/Components/AnimationCache",
        "//submodules/AnimationUI",
        "//submodules/AppBundle",
        "//submodules/AsyncDisplayKit",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/ComponentFlow",
        "//submodules/ContextUI",
        "//submodules/Display",
        "//submodules/IosappUI/Components/EmojiStatusComponent",
        "//submodules/IosappUI/Components/EntityKeyboard",
        "//submodules/IosappUI/Components/GlassBackgroundComponent",
        "//submodules/IosappUI/Components/LottieComponent",
        "//submodules/Markdown",
        "//submodules/IosappUI/Components/MultiAnimationRenderer",
        "//submodules/ReactionSelectionNode",
        "//submodules/ReactionSelectionNode:ReactionContextGeometry",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/IosappCore",
        "//submodules/IosappPresentationData",
        "//submodules/TextFormat",
        "//submodules/IosappUI/Components/TextNodeWithEntities",
        "//submodules/TextSelectionNode",
        "//submodules/UIKitRuntimeUtils",
        "//submodules/UndoUI",
        "//submodules/IosappUI/Components/LensTransition",
        "//submodules/Components/BalancedTextComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "ContextControllerImplTestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        ":ContextControllerImpl",
        "//submodules/AsyncDisplayKit",
        "//submodules/ContextUI",
        "//submodules/Display",
    ],
)

# The runner MUST pin a real device/OS: the default runner picks an invalid
# device and the test process exits 15.
ios_test_runner(
    name = "ContextControllerImplTestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "ContextControllerImplTests",
    minimum_os_version = "15.0",
    runner = ":ContextControllerImplTestRunner",
    deps = [
        ":ContextControllerImplTestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)
