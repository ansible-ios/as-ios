load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "GalleryUI",
    module_name = "GalleryUI",
    srcs = glob([
		"Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/UrlWhitelist",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/Postbox:Postbox",
        "//submodules/IosappCore:IosappCore",
        "//submodules/IosappPresentationData:IosappPresentationData",
        "//submodules/TextFormat:TextFormat",
        "//submodules/AccountContext:AccountContext",
        "//submodules/IosappUniversalVideoContent:IosappUniversalVideoContent",
        "//submodules/WebsiteType:WebsiteType",
        "//submodules/ScreenCaptureDetection:ScreenCaptureDetection",
        "//submodules/OpenInExternalAppUI:OpenInExternalAppUI",
        "//submodules/SwipeToDismissGesture:SwipeToDismissGesture",
        "//submodules/CheckNode:CheckNode",
        "//submodules/AppBundle:AppBundle",
        "//submodules/StickerPackPreviewUI:StickerPackPreviewUI",
        "//submodules/OverlayStatusController:OverlayStatusController",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/UrlEscaping:UrlEscaping",
        "//submodules/ManagedAnimationNode:ManagedAnimationNode",
        "//submodules/ContextUI:ContextUI",
        "//submodules/SaveToCameraRoll:SaveToCameraRoll",
        "//submodules/IosappUIPreferences:IosappUIPreferences",
        "//submodules/ImageContentAnalysis:ImageContentAnalysis",
        "//submodules/TextSelectionNode:TextSelectionNode",
        "//submodules/Speak:Speak",
        "//submodules/UndoUI:UndoUI",
        "//submodules/InvisibleInkDustNode:InvisibleInkDustNode",
        "//submodules/TranslateUI:TranslateUI",
        "//submodules/ShimmerEffect:ShimmerEffect",
        "//submodules/Utils/RangeSet:RangeSet",
        "//submodules/IosappUI/Components/TextNodeWithEntities:TextNodeWithEntities",
        "//submodules/IosappUI/Components/AnimationCache:AnimationCache",
        "//submodules/IosappUI/Components/MultiAnimationRenderer:MultiAnimationRenderer",
        "//submodules/IosappUI/Components/SliderContextItem",
        "//submodules/IosappUI/Components/SectionTitleContextItem",
        "//submodules/TooltipUI",
        "//submodules/IosappNotices",
        "//submodules/Pasteboard",
        "//submodules/IosappUI/Components/Chat/ChatRichTextEditorComposer",
        "//submodules/AdUI",
        "//submodules/IosappUI/Components/Ads/AdsInfoScreen",
        "//submodules/IosappUI/Components/Ads/AdsReportScreen",
        "//submodules/UrlHandling",
        "//submodules/IosappUI/Components/SaveProgressScreen",
        "//submodules/IosappUI/Components/RasterizedCompositionComponent",
        "//submodules/IosappUI/Components/BadgeComponent",
        "//submodules/IosappUI/Components/AnimatedTextComponent",
        "//submodules/IosappUI/Components/LottieComponent",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/MultilineTextWithEntitiesComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/ComponentFlow",
        "//submodules/IosappUI/Components/ToastComponent",
        "//submodules/SemanticStatusNode",
        "//submodules/IosappUI/Components/PlainButtonComponent",
        "//submodules/AvatarNode",
        "//submodules/PhotoResources",
        "//submodules/IosappUI/Components/EdgeEffect",
        "//submodules/IosappUI/Components/GlassBackgroundComponent",
        "//submodules/IosappUI/Components/GlassControls",
        "//submodules/IosappUI/Components/VideoPlaybackControlsComponent",
        "//submodules/UIKitRuntimeUtils",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "GalleryUITestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        ":GalleryUI",
    ],
)

# The runner MUST pin a real device/OS: the default runner picks an invalid
# device and the test process exits 15.
ios_test_runner(
    name = "GalleryUITestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "GalleryUITests",
    minimum_os_version = "15.0",
    runner = ":GalleryUITestRunner",
    deps = [
        ":GalleryUITestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)
