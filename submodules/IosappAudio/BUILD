load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library", "swift_test")
load("@build_bazel_rules_apple//apple:ios.bzl", "ios_unit_test")
load("@build_bazel_rules_apple//apple/testing/default_runner:ios_test_runner.bzl", "ios_test_runner")

swift_library(
    name = "IosappAudio",
    module_name = "IosappAudio",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
    ],
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "IosappAudioTestsLib",
    testonly = True,
    srcs = glob([
        "Tests/**/*.swift",
    ], exclude = [
        "Tests/Policy/**",
    ]),
    deps = [
        ":IosappAudio",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
    ],
)

ios_test_runner(
    name = "IosappAudioTestRunner",
    device_type = "iPhone 17",
    os_version = "26.5",
)

ios_unit_test(
    name = "IosappAudioTests",
    minimum_os_version = "15.0",
    runner = ":IosappAudioTestRunner",
    deps = [
        ":IosappAudioTestsLib",
    ],
    visibility = [
        "//visibility:public",
    ],
)

# Host (macOS) test of the session policy: the policy and the value types it uses need nothing but
# Foundation, so they are compiled straight into the test, without UIKit or AVFoundation.
# Run with `./build-input/bazel-9.2.0-darwin-arm64 test //submodules/IosappAudio:AudioSessionConcurrencyPolicyTests`.
swift_test(
    name = "AudioSessionConcurrencyPolicyTests",
    srcs = [
        "Sources/AudioSessionConcurrencyPolicy.swift",
        "Sources/ConcurrentAudioSessionSwitch.swift",
        "Sources/ManagedAudioSessionTypes.swift",
    ] + glob([
        "Tests/Policy/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
)
