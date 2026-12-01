load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "AttachmentUI",
    module_name = "AttachmentUI",
    srcs = glob([
		"Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/IosappCore:IosappCore",
        "//submodules/IosappPresentationData:IosappPresentationData",
        "//submodules/IosappUIPreferences:IosappUIPreferences",
        "//submodules/AccountContext:AccountContext",
        "//submodules/LegacyComponents:LegacyComponents",
        "//submodules/IosappStringFormatting:IosappStringFormatting",
        "//submodules/AppBundle:AppBundle",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/UIKitRuntimeUtils:UIKitRuntimeUtils",
        "//submodules/DirectionalPanGesture:DirectionalPanGesture",
        "//submodules/AttachmentTextInputPanelNode:AttachmentTextInputPanelNode",
        "//submodules/ChatSendMessageActionUI:ChatSendMessageActionUI",
        "//submodules/ContextUI:ContextUI",
        "//submodules/ManagedAnimationNode:ManagedAnimationNode",
        "//submodules/PhotoResources:PhotoResources",
        "//submodules/MediaResources:MediaResources",
        "//submodules/SemanticStatusNode:SemanticStatusNode",
        "//submodules/MoreButtonNode:MoreButtonNode",
        "//submodules/Components/AnimatedStickerComponent:AnimatedStickerComponent",
        "//submodules/Components/MultilineTextComponent:MultilineTextComponent",
        "//submodules/ShimmerEffect:ShimmerEffect",
        "//submodules/TextFormat:TextFormat",
        "//submodules/IosappUI/Components/LegacyMessageInputPanel",
        "//submodules/IosappUI/Components/LegacyMessageInputPanelInputView",
        "//submodules/ReactionSelectionNode",
        "//submodules/IosappUI/Components/Chat/TopMessageReactions",
        "//submodules/IosappUI/Components/MinimizedContainer",
        "//submodules/IosappUI/Components/GlassBackgroundComponent",
        "//submodules/IosappUI/Components/EdgeEffect",
        "//submodules/IosappUI/Components/LiquidLens",
        "//submodules/IosappUI/Components/TabSelectionRecognizer",
        "//submodules/IosappBaseController",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "AttachmentUITestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        ":AttachmentUI",
        "//submodules/Display:Display",
    ],
)

ios_test_runner(
    name = "AttachmentUITestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "AttachmentUITests",
    minimum_os_version = "15.0",
    runner = ":AttachmentUITestRunner",
    deps = [
        ":AttachmentUITestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)
