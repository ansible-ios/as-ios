load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "WebUI",
    module_name = "WebUI",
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
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/AccountContext:AccountContext",
        "//submodules/AttachmentUI:AttachmentUI",
        "//submodules/HexColor:HexColor",
        "//submodules/PhotoResources:PhotoResources",
        "//submodules/MediaResources",
        "//submodules/ShimmerEffect:ShimmerEffect",
        "//submodules/LegacyComponents:LegacyComponents",
        "//submodules/UrlHandling:UrlHandling",
        "//submodules/MoreButtonNode:MoreButtonNode",
        "//submodules/IosappUI/Components/MoreHeaderButton",
        "//submodules/BotPaymentsUI:BotPaymentsUI",
        "//submodules/PromptUI:PromptUI",
        "//submodules/PhoneNumberFormat:PhoneNumberFormat",
        "//submodules/QrCodeUI:QrCodeUI",
        "//submodules/InstantPageUI:InstantPageUI",
        "//submodules/CheckNode:CheckNode",
        "//submodules/Markdown:Markdown",
        "//submodules/TextFormat:TextFormat",
        "//submodules/LocalAuth",
        "//submodules/InstantPageCache",
        "//submodules/OpenInExternalAppUI",
        "//submodules/ComponentFlow",
        "//submodules/IosappUI/Components/EmojiStatusComponent",
        "//submodules/UndoUI",
        "//submodules/OverlayStatusController",
        "//submodules/IosappUIPreferences",
        "//submodules/Components/LottieAnimationComponent",
        "//submodules/IosappUI/Components/EmojiTextAttachmentView",
        "//submodules/IosappUI/Components/Gifts/GiftAnimationComponent",
        "//submodules/IosappUI/Components/ListItemComponentAdaptor",
        "//submodules/IosappUI/Components/ListSectionComponent",
        "//submodules/IosappUI/Components/ListActionItemComponent",
        "//submodules/IosappUI/Components/Chat/ChatMessageItemImpl",
        "//submodules/IosappUI/Components/PremiumPeerShortcutComponent",
        "//submodules/DeviceLocationManager",
        "//submodules/DeviceAccess",
        "//submodules/IosappUI/Components/Utils/GenerateStickerPlaceholderImage",
        "//submodules/AvatarNode",
        "//submodules/IosappUI/Components/GlassBarButtonComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/IosappUI/Components/LottieComponent",
        "//submodules/IosappUI/Components/AlertComponent",
        "//submodules/IosappUI/Components/AvatarComponent",
        "//submodules/IosappUI/Components/AlertComponent/AlertCheckComponent",
        "//submodules/IosappUI/Components/AlertComponent/AlertTransferHeaderComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "WebUITestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        ":WebUI",
        "//submodules/Display:Display",
    ],
)

ios_test_runner(
    name = "WebUITestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "WebUITests",
    minimum_os_version = "15.0",
    runner = ":WebUITestRunner",
    deps = [
        ":WebUITestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)
