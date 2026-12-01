load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "ContactListUI",
    module_name = "ContactListUI",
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
        "//submodules/AccountContext:AccountContext",
        "//submodules/IosappUIPreferences:IosappUIPreferences",
        "//submodules/MergeLists:MergeLists",
        "//submodules/SearchUI:SearchUI",
        "//submodules/ChatListSearchItemHeader:ChatListSearchItemHeader",
        "//submodules/ItemListPeerItem:ItemListPeerItem",
        "//submodules/ContactsPeerItem:ContactsPeerItem",
        "//submodules/IosappPermissionsUI:IosappPermissionsUI",
        "//submodules/IosappNotices:IosappNotices",
        "//submodules/AlertUI:AlertUI",
        "//submodules/IosappUI/Components/AlertComponent",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/ShareController:ShareController",
        "//submodules/AppBundle:AppBundle",
        "//submodules/OverlayStatusController:OverlayStatusController",
        "//submodules/PhoneNumberFormat:PhoneNumberFormat",
        "//submodules/SolidRoundedButtonNode:SolidRoundedButtonNode",
        "//submodules/StickerResources:StickerResources",
        "//submodules/AnimatedStickerNode:AnimatedStickerNode",
        "//submodules/IosappAnimatedStickerNode:IosappAnimatedStickerNode",
        "//submodules/QrCodeUI:QrCodeUI",
        "//submodules/LocalizedPeerData:LocalizedPeerData",
        "//submodules/IosappUI/Components/Stories/StoryContainerScreen",
        "//submodules/IosappUI/Components/Stories/StoryPeerListComponent",
        "//submodules/IosappUI/Components/ChatListTitleView",
        "//submodules/IosappUI/Components/ChatListHeaderComponent",
        "//submodules/IosappUI/Components/NavigationBarComponent",
        "//submodules/ComponentFlow",
        "//submodules/TooltipUI",
        "//submodules/UndoUI",
        "//submodules/IosappIntents",
        "//submodules/ContextUI",
        "//submodules/IosappUI/Components/EdgeEffect",
        "//submodules/IosappUI/Components/SearchInputPanelComponent",
        "//submodules/IosappUI/Components/AnimatedTextComponent",
        "//submodules/IosappUI/Components/ButtonComponent",
        "//submodules/SearchBarNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "ContactListUITestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        ":ContactListUI",
    ],
)

# The runner MUST pin a real device/OS: the default runner picks an invalid
# device and the test process exits 15.
ios_test_runner(
    name = "ContactListUITestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "ContactListUITests",
    minimum_os_version = "15.0",
    runner = ":ContactListUITestRunner",
    deps = [
        ":ContactListUITestsLib",
    ],
)
