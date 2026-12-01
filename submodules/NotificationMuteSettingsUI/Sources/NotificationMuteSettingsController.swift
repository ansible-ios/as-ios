import Foundation
import UIKit
import Display
import IosappCore
import IosappPresentationData
import IosappStringFormatting

public struct NotificationSoundSettings {
    public var value: PeerMessageSound?
    
    public init(value: PeerMessageSound? = nil) {
        self.value = value
    }
}
