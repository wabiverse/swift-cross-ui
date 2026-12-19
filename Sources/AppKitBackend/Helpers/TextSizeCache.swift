import AppKit
@_spi(Backends) import SwiftCrossUI

@MainActor
final class TextSizeCache {
    private struct Key: Hashable {
        var text: String
        var proposedWidth: Int?
        var proposedHeight: Int?
        var font: Font.Resolved
        var alignment: HorizontalAlignment
    }
    private var sizes = [Key: NSRect]()
    private let maxCount = 1000

    func size(
        of text: String,
        proposedWidth: Int?,
        proposedHeight: Int?,
        environment: EnvironmentValues,
        measure: () -> NSRect
    ) -> NSRect {
        let key = Key(
            text: text,
            proposedWidth: proposedWidth,
            proposedHeight: proposedHeight,
            font: environment.resolvedFont,
            alignment: environment.multilineTextAlignment
        )
        if let size = sizes[key] { return size }

        let size = measure()
        if sizes.count > maxCount {
            sizes.removeAll()
        }
        sizes[key] = size
        return size
    }
}
