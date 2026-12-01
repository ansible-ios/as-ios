load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "CompanionSettingsScreen",
    module_name = "CompanionSettingsScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/IosappCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/SheetComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/IosappUI/Components/GlassBarButtonComponent",
        "//submodules/IosappPresentationData",
        "//submodules/IosappUIPreferences",
        "//submodules/AccountContext",
        "//submodules/IosappUI/Components/Chat/ChatCompanion",
    ],
    visibility = [
        "//visibility:public",
    ],
)
