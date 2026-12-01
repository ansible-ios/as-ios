load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "TextProcessingScreen",
    module_name = "TextProcessingScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/IosappPresentationData",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/AccountContext",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/IosappUI/Components/ButtonComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/IosappCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/PresentationDataUtils",
        "//submodules/Components/ResizableSheetComponent",
        "//submodules/IosappUI/Components/GlassBarButtonComponent",
        "//submodules/IosappUI/Components/GlassBackgroundComponent",
        "//submodules/IosappUI/Components/TabBarComponent",
        "//submodules/TranslateUI",
        "//submodules/TextFormat",
        "//submodules/IosappUI/Components/PlainButtonComponent",
        "//submodules/IosappUI/Components/CheckComponent",
        "//submodules/ShimmerEffect",
        "//submodules/IosappUI/Components/LottieComponent",
        "//submodules/IosappUI/Components/ListSectionComponent",
        "//submodules/IosappUI/Components/ListActionItemComponent",
        "//submodules/IosappUI/Components/TooltipComponent",
        "//submodules/IosappUI/Components/ToastComponent",
        "//submodules/IosappUI/Components/InteractiveTextComponent",
        "//submodules/IosappUI/Components/EmojiStatusComponent",
        "//submodules/IosappUI/Components/ListMultilineTextFieldItemComponent",
        "//submodules/IosappUI/Components/TextFieldComponent",
        "//submodules/IosappUI/Components/EntityKeyboard",
        "//submodules/IosappNotices",
        "//submodules/Markdown",
        "//submodules/IosappUIPreferences",
        "//submodules/ChatSendMessageActionUI",
        "//submodules/TextSelectionNode",
        "//submodules/Pasteboard",
        "//submodules/Speak",
        "//submodules/ContextUI",
        "//submodules/InstantPageUI",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "TextProcessingScreenTestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        ":TextProcessingScreen",
    ],
)

ios_test_runner(
    name = "TextProcessingScreenTestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "TextProcessingScreenTests",
    minimum_os_version = "15.0",
    runner = ":TextProcessingScreenTestRunner",
    deps = [
        ":TextProcessingScreenTestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)
