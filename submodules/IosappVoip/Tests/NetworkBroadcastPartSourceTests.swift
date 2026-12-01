import Foundation
import XCTest
@testable import IosappVoip

// Debug builds capture real broadcast parts (the decoders' fixtures) from a launch argument as well as from the
// environment.
final class NetworkBroadcastPartSourceTests: XCTestCase {
    #if DEBUG
    func testTheCaptureLaunchArgument() {
        XCTAssertFalse(NetworkBroadcastPartSource.capturesParts(environment: [:], arguments: ["Iosapp"]))
        XCTAssertTrue(NetworkBroadcastPartSource.capturesParts(environment: ["TG_BROADCAST_PART_CAPTURE": "1"], arguments: ["Iosapp"]))
        XCTAssertTrue(NetworkBroadcastPartSource.capturesParts(environment: [:], arguments: ["Iosapp", "-broadcastPartCapture"]))
    }
    #endif
}
