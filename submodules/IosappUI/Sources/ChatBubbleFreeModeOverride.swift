import Foundation
import IosappCore
import IosappPresentationData

// `chatForcesBubbleFreeMode` lives with the chat's look rule (IosappPresentationData's `ChatLook.swift`), which the
// profile's chat tabs share.

/// `presentationData` (Bubble Mode on) as the bubble-free mode shows a chat: in `theme`, with bubble-free corners, on the
/// plain page.
func bubbleFreeModePresentationData(_ presentationData: PresentationData, theme: PresentationTheme) -> PresentationData {
    var corners = presentationData.chatBubbleCorners
    corners.bubbleMode = false
    return presentationData.withUpdated(theme: theme).withChatBubbleCorners(corners).withUpdated(chatWallpaper: bubblelessChatWallpaper(theme: theme))
}
