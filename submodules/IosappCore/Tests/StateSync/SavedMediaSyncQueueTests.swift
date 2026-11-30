import XCTest
import Postbox
@testable import IosappCore

final class SavedMediaSyncQueueTests: XCTestCase {
    func testRepeatedRefreshesCompactExistingReadsAndPreserveEdits() throws {
        let fixture = try StateSyncFixture(name: "saved-media-sync")
        defer { XCTAssertTrue(fixture.close()) }
        let counts = fixture.transaction { transaction -> [Int] in
            let peer = PeerId(0)
            let gifs = OperationLogTags.SynchronizeSavedGifs
            let stickers = OperationLogTags.SynchronizeSavedStickers
            for _ in 0..<65 {
                transaction.operationLogAddEntry(peerId: peer, tag: gifs, tagLocalIndex: .automatic, tagMergedIndex: .automatic, contents: SynchronizeSavedGifsOperation(content: .sync))
                transaction.operationLogAddEntry(peerId: peer, tag: stickers, tagLocalIndex: .automatic, tagMergedIndex: .automatic, contents: SynchronizeSavedStickersOperation(content: .sync))
            }
            for _ in 0..<64 {
                addSynchronizeSavedGifsOperation(transaction: transaction, operation: .sync)
                addSynchronizeSavedStickersOperation(transaction: transaction, operation: .sync)
            }
            func count(_ tag: PeerOperationLogTag) -> Int {
                var count = 0
                transaction.operationLogEnumerateEntries(peerId: peer, tag: tag) { _ in
                    count += 1
                    return true
                }
                return count
            }
            let reads = [count(gifs), count(stickers)]
            addSynchronizeSavedGifsOperation(transaction: transaction, operation: .add(id: 41, accessHash: 0, fileReference: nil))
            addSynchronizeSavedGifsOperation(transaction: transaction, operation: .remove(id: 41, accessHash: 0))
            addSynchronizeSavedGifsOperation(transaction: transaction, operation: .sync)
            var order: [String] = []
            transaction.operationLogEnumerateEntries(peerId: peer, tag: gifs) { entry in
                guard let operation = entry.contents as? SynchronizeSavedGifsOperation else { return false }
                switch operation.content {
                case .add: order.append("add")
                case .remove: order.append("remove")
                case .sync: order.append("sync")
                }
                return true
            }
            XCTAssertEqual(order, ["add", "remove", "sync"])
            return reads
        }
        XCTAssertEqual(counts, [1, 1])
    }
}
