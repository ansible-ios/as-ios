load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "ChatHistoryListViewBackend",
    module_name = "ChatHistoryListViewBackend",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/Display:Display",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/Components/ComponentDisplayAdapters:ComponentDisplayAdapters",
        "//submodules/IosappPresentationData:IosappPresentationData",
        "//submodules/IosappUI/Components/CoreList:CoreList",
        "//submodules/IosappUI/Components/CoreListComponentHost",
        "//submodules/IosappUI/Components/Chat/ChatMessageItem",
        "//submodules/IosappUI/Components/Chat/ChatMessageItemImpl",
        "//submodules/IosappUI/Components/Chat/ChatMessageItemView",
        "//submodules/IosappCore:IosappCore",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "ChatHistoryListViewBackendTestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ]),
    deps = [
        ":ChatHistoryListViewBackend",
        "//submodules/IosappUI/Components/CoreList:CoreList",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/Display:Display",
        "//submodules/IosappUI/Components/Chat/ChatMessageItemView",
    ],
)

ios_test_runner(
    name = "ChatHistoryListViewBackendTestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "ChatHistoryListViewBackendTests",
    env = {"REUSE_GLOBAL_SIMULATOR": "1"},
    minimum_os_version = "15.0",
    runner = ":ChatHistoryListViewBackendTestRunner",
    deps = [
        ":ChatHistoryListViewBackendTestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)
