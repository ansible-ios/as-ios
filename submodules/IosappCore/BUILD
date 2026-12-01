load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "IosappCore",
    module_name = "IosappCore",
    # Sources/**/SwiftPMGenerated holds the SwiftPM copy of the Lean core's Swift bindings
    # (SyncCore/generate-swiftpm.sh); Bazel uses the copy it generates itself.
    srcs = glob(
        ["Sources/**/*.swift"],
        exclude = ["Sources/**/SwiftPMGenerated/**"],
    ) + ["//submodules/IosappCore/SyncCore:SyncCoreBindingsSwift"],
    copts = [
        "-warnings-as-errors",
        "-DTELEGRAM_NEWS_FEED_API",
        "-DTELEGRAM_BOT_PROFILE_WIDGET_API",
    ],
    deps = [
        "//submodules/IosappCore/SyncCore:LeanSyncCoreC",
        "//submodules/IosappApi:IosappApi",
        "//submodules/MtProtoKit:MtProtoKit",
        "//submodules/MediaPreuploadRegistry:MediaPreuploadRegistry",
        "//submodules/WebProxyTransport:WebProxyTransport",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/Postbox:Postbox",
        "//submodules/CloudData:CloudData",
        "//submodules/EncryptionProvider:EncryptionProvider",
        "//submodules/CryptoUtils:CryptoUtils",
        "//submodules/NetworkLogging:NetworkLogging",
        "//submodules/Reachability:Reachability",
        "//submodules/ManagedFile:ManagedFile",
        "//submodules/Utils/RangeSet:RangeSet",
        "//submodules/Utils/DarwinDirStat",
        "//submodules/Emoji",
        "//submodules/IosappCore/FlatBuffers",
        "//submodules/IosappCore/FlatSerialization",
        "//submodules/MurMurHash32",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "IosappCoreTestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]) + ["//submodules/IosappCore/SyncCore:SyncModelBindingsSwift"],
    copts = [
        "-DTELEGRAM_NEWS_FEED_API",
        "-DTELEGRAM_BOT_PROFILE_WIDGET_API",
    ],
    deps = [
        ":IosappCore",
        # The Lean model server (SyncCore/Model/), for ServerModelDifferentialTests.
        "//submodules/IosappCore/SyncCore:LeanSyncCoreC",
        "//submodules/IosappCore/SyncCore:LeanSyncModelC",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/IosappApi:IosappApi",
        "//submodules/Utils/RangeSet:RangeSet",
        "//submodules/MtProtoKit:MtProtoKit",
        "//submodules/Postbox:Postbox",
        "//submodules/WebProxyTransport:WebProxyTransport",
        # InstantPageButtonLinkStyleTests round-trips through the flatc-generated IosappCore_* types.
        "//submodules/IosappCore/FlatBuffers",
        "//submodules/IosappCore/FlatSerialization",
    ],
)

ios_test_runner(
    name = "IosappCoreTestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

# With the truth sessions' outbox steps on (M6b) the suites run about 13 minutes (old path) and over 15 (core path:
# TruthFlipTests' 200 default seeds alone take 9), past a long test's 900 s: eternal (3600 s).
ios_unit_test(
    name = "IosappCoreTests",
    timeout = "eternal",
    minimum_os_version = "15.0",
    runner = ":IosappCoreTestRunner",
    deps = [
        ":IosappCoreTestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)

# The same tests with every AccountStateManager on the Lean sync core's path (`useLeanSyncCore`, read from
# LEAN_SYNC_CORE by StateSyncFixture and the tests that build a manager themselves; LeanSyncCoreHostTests run only
# here). docs/superpowers/plans/2026-10-27-lean-sync-core-m2a/run-core-tests.sh runs it by class.
ios_unit_test(
    name = "IosappCoreTestsLeanSyncCore",
    timeout = "eternal",
    minimum_os_version = "15.0",
    runner = ":IosappCoreTestRunner",
    env = {
        "LEAN_SYNC_CORE": "1",
    },
    deps = [
        ":IosappCoreTestsLib",
    ],
)
