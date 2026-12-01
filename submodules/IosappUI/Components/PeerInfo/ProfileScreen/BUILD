load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_application", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")
load("@rules_shell//shell:sh_binary.bzl", "sh_binary")
load(
    "@build_bazel_rules_apple//apple:resources.bzl",
    "apple_resource_bundle",
)
load("//build-system/bazel-utils:plist_fragment.bzl",
    "plist_fragment",
)

filegroup(
    name = "ProfileScreenMetalResources",
    srcs = glob([
        "MetalResources/**/*.metal",
    ]),
    visibility = ["//visibility:public"],
)

plist_fragment(
    name = "ProfileScreenBundleInfoPlist",
    extension = "plist",
    template =
    """
    <key>CFBundleIdentifier</key>
    <string>org.telegram.ProfileScreen</string>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleName</key>
    <string>ProfileScreen</string>
    """
)

apple_resource_bundle(
    name = "ProfileScreenBundle",
    infoplists = [
        ":ProfileScreenBundleInfoPlist",
    ],
    resources = [
        ":ProfileScreenMetalResources",
    ],
)

swift_library(
    name = "ProfileScreen",
    module_name = "ProfileScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    data = [
        ":ProfileScreenBundle",
    ],
    deps = [
        "//submodules/AccountContext",
        "//submodules/AccountUtils",
        "//submodules/CallListUI",
        "//submodules/ContactListUI",
        "//submodules/PassportUI",
        "//submodules/PasswordSetupUI",
        "//submodules/InstantPageCache",
        "//submodules/IosappUI/Components/Settings/SettingsModel",
        "//submodules/IosappUI/Components/MessageWidget/MessageWidget",
        "//submodules/IosappUI/Components/MessageWidget/MessageWidgetStorage",
        "//submodules/IosappUI/Components/Chat/ChatMessageWidgetBubbleContentNode",
        "//submodules/SolidRoundedButtonNode",
        "//submodules/AppBundle",
        "//submodules/AttachmentUI",
        "//submodules/Markdown",
        "//submodules/StatisticsUI",
        "//submodules/SettingsUI",
        "//submodules/IosappUI/Components/PeerInfo/VerifyAlertController",
        "//submodules/IosappUI/Components/ButtonComponent",
        "//submodules/WebUI",
        "//submodules/IosappUI/Components/AgentConnectScreen",
        "//submodules/AsyncDisplayKit",
        "//submodules/AvatarNode",
        "//submodules/CalendarMessageScreen",
        "//submodules/ChatInterfaceState",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/ComponentFlow",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/MultilineTextWithEntitiesComponent",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/ContextUI",
        "//submodules/Display",
        "//submodules/EncryptionKeyVisualization",
        "//submodules/GalleryData",
        "//submodules/HashtagSearchUI",
        "//submodules/ImageBlur",
        "//submodules/LegacyMediaPickerUI",
        "//submodules/ListMessageItem",
        "//submodules/ManagedAnimationNode",
        "//submodules/MediaPickerUI",
        "//submodules/MediaResources",
        "//submodules/MetalEngine",
        "//submodules/OpenInExternalAppUI",
        "//submodules/OverlayStatusController",
        "//submodules/Pasteboard",
        "//submodules/PeerInfoUI",
        "//submodules/IosappUI/Components/ForumCreateTopicScreen",
        "//submodules/StickerPackPreviewUI",
        "//submodules/IosappUI/Components/Settings/PeerNameColorScreen",
        "//submodules/InviteLinksUI",
        "//submodules/IosappUI/Components/Settings/BoostLevelIconComponent",
        "//submodules/IosappUI/Components/Settings/PeerNameColorItem",
        "//submodules/IosappUI/Components/ShareWithPeersScreen",
        "//submodules/IosappUI/Components/NotificationExceptionsScreen",
        "//submodules/PeerInfoUI/CreateExternalMediaStreamScreen",
        "//submodules/IosappCallsUI",
        "//submodules/ItemListPeerItem",
        "//submodules/ItemListUI",
        "//submodules/PhoneNumberFormat",
        "//submodules/PremiumUI",
        "//submodules/PresentationDataUtils",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/SearchUI",
        "//submodules/SearchBarNode",
        "//submodules/IosappCore",
        "//submodules/IosappIntents",
        "//submodules/IosappNotices",
        "//submodules/IosappPresentationData",
        "//submodules/IosappStringFormatting",
        "//submodules/IosappUI/Components/AlertComponent",
        "//submodules/IosappUI/Components/AvatarComponent",
        "//submodules/IosappUI/Components/Chat/ChatHistorySearchContainerNode",
        "//submodules/IosappUI/Components/Chat/ChatRichTextEditorComposer",
        "//submodules/IosappUI/Components/ChatControllerInteraction",
        "//submodules/IosappUI/Components/ChatMediaEditorScreen",
        "//submodules/IosappUI/Components/ChatScheduleTimeController",
        "//submodules/IosappUI/Components/ChatTimerScreen",
        "//submodules/IosappUI/Components/EdgeEffect",
        "//submodules/IosappUI/Components/EmojiStatusComponent",
        "//submodules/IosappUI/Components/Gifts/GiftViewScreen",
        "//submodules/IosappUI/Components/GlassBackgroundComponent",
        "//submodules/IosappUI/Components/LensTransition",
        "//submodules/IosappUI/Components/LottieComponent",
        "//submodules/IosappUI/Components/NavigationExpansionTransition",
        "//submodules/IosappUI/Components/NotificationPeerExceptionController",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoChatPaneNode",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoChatListPaneNode",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoCommon",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoData",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoPaneNode",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoPanes",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoStoryGridScreen",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoRatingComponent",
        "//submodules/IosappUI/Components/PeerInfo/PeerInfoVisualMediaPaneNode",
        "//submodules/IosappUI/Components/PeerInfo/ProfileLevelInfoScreen",
        "//submodules/IosappUI/Components/CoreList",
        "//submodules/IosappUI/Components/PeerInfo/ProfileModel",
        "//submodules/IosappUI/Components/PeerInfo/ProfileMotion",
        "//submodules/IosappUI/Components/PeerInfo/ProfileMusicAnalysis",
        "//submodules/AudioFeatureExtraction",
        "//submodules/IosappUI/Components/EmojiTextAttachmentView",
        "//submodules/Utils/LokiRng",
        "//submodules/IosappUI/Components/MediaManager/PeerMessagesMediaPlaylist",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/IosappUI/Components/TextProcessingScreen",
        "//submodules/ChatListUI",
        "//submodules/LocationResources",
        "//submodules/LocationUI",
        "//submodules/IosappUI/Components/Stories/StoryContainerScreen",
        "//submodules/IosappUI/Components/Stories/AvatarStoryIndicatorComponent",
        "//submodules/PeerAvatarGalleryUI",
        "//submodules/IosappUI/Components/PeerReportScreen",
        "//submodules/GalleryUI",
        "//submodules/IosappUIPreferences",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/TextFormat",
        "//submodules/IosappUI/Components/TextFieldComponent",
        "//submodules/IosappUI/Components/MediaEditor",
        "//submodules/IosappUI/Components/MediaEditorScreen",
        "//submodules/IosappUI/Components/CameraScreen",
        "//submodules/IosappUI/Components/AvatarEditorScreen",
        "//submodules/MapResourceToAvatarSizes",
        "//submodules/RadialStatusNode",
        "//submodules/IosappUI/Components/AlertComponent/AlertTransferHeaderComponent",
        "//submodules/TooltipUI",
        "//submodules/TranslateUI",
        "//submodules/UIKitRuntimeUtils",
        "//submodules/UndoUI",
        "//submodules/IosappUI/Components/PeerManagement/OldChannelsController",
        "//submodules/IosappUI/Components/PeerAllowedReactionsScreen",
        "//submodules/IosappUI/Components/Settings/BirthdayPickerScreen",
        "//submodules/IosappUI/Components/Settings/PeerSelectionScreen",
        "//submodules/UrlWhitelist",
        "//submodules/IosappUI/Components/News/NewsFeedSupport",
        "//submodules/DeviceAccess",
        "//submodules/PhotoResources",
        "//submodules/IosappUI/Components/PeerInfo/AccountPeerContextItem",
        "//submodules/IosappUI/Components/NavigationBarNode",
        "//submodules/IosappUI/Components/NavigationBarComponent",
        "//submodules/QrCode",
        "//submodules/IosappUI/Components/EmojiStatusSelectionComponent",
        "//submodules/IosappUI/Components/EntityKeyboard",
        "//submodules/LegacyComponents",
        "//submodules/SSignalKit/SSignalKit",
    ],
    visibility = [
        "//visibility:public",
    ],
)

# The page's scroll facade on its own: ProfileScreen links AccountContext, which a test process cannot, so the test
# library compiles the facade's one file with its tests (it imports only UIKit, CoreList and ProfileModel).
swift_library(
    name = "ProfilePageScrollerTestsLib",
    testonly = True,
    srcs = [
        "Sources/ProfilePageScroller.swift",
        "Sources/ProfileMotionWriter.swift",
        "Sources/ProfileHeaderBake.swift",
        "Sources/PageCore/ProfilePageMotion.swift",
        "Sources/ProfilePhotoMaskPath.swift",
        "Sources/ProfileCardResampleCache.swift",
        "Sources/ProfileCardColorCache.swift",
    ] + glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        "//submodules/IosappUI/Components/CoreList",
        "//submodules/IosappUI/Components/PeerInfo/ProfileModel",
    ],
)

swift_library(
    name = "ProfilePageScrollerTestHostLib",
    testonly = True,
    srcs = [
        "TestHost/ProfilePageScrollerTestHost.swift",
    ],
    deps = [
        "//submodules/IosappUI/Components/CoreList",
        "//submodules/IosappUI/Components/PeerInfo/ProfileModel",
    ],
)

plist_fragment(
    name = "ProfilePageScrollerTestHostInfoPlist",
    extension = "plist",
    template = """
    <key>CFBundleIdentifier</key>
    <string>org.telegram.ProfilePageScrollerTestHost</string>
    <key>CFBundleName</key>
    <string>ProfilePageScrollerTestHost</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>UILaunchScreen</key>
    <dict/>
    """
)

ios_application(
    name = "ProfilePageScrollerTestHost",
    testonly = True,
    bundle_id = "org.telegram.ProfilePageScrollerTestHost",
    families = ["iphone"],
    minimum_os_version = "15.0",
    infoplists = [":ProfilePageScrollerTestHostInfoPlist"],
    deps = [
        "//Tests/Common:Main",
        ":ProfilePageScrollerTestHostLib",
    ],
)

# The reused test simulator would otherwise keep the previous host build, and with it the previous code under test.
sh_binary(
    name = "UninstallProfilePageScrollerTestHost",
    srcs = ["TestHost/uninstall_test_host.sh"],
)

ios_test_runner(
    name = "ProfilePageScrollerTestRunner",
    pre_action = ":UninstallProfilePageScrollerTestHost",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "ProfilePageScrollerTests",
    # A hosted test boots its simulator and launches the host: xctestrunner retries a stuck launch up to three times,
    # which the default 300 s cut short on a busy machine.
    timeout = "long",
    minimum_os_version = "15.0",
    # One reused simulator ("BAZEL_TEST_<device>_<os>") instead of a fresh one per run: a fresh one cost minutes per run
    # (a 60 s boot wait and stuck xcodebuild launches retried at 150 s each) for under a second of tests.
    env = {"REUSE_GLOBAL_SIMULATOR": "1"},
    runner = ":ProfilePageScrollerTestRunner",
    test_host = ":ProfilePageScrollerTestHost",
    deps = [
        ":ProfilePageScrollerTestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)
