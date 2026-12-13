extension TikTok.Upload {
    @frozen public struct Range: Hashable, Sendable {
        public var bytes: Swift.Range<Int>
        public var size: Cardinal

        public init(_ bytes: Swift.Range<Int>, of size: Cardinal) {
            self.bytes = bytes
            self.size = size
        }
    }
}

extension TikTok.Upload.Range: LosslessStringConvertible {
    public init?(_ description: String) {
        guard description.hasPrefix("bytes ") else { return nil }
        let parts = description.dropFirst(6).split(separator: "/", omittingEmptySubsequences: false)
        guard parts.count == 2, let size = Int(parts[1]) else { return nil }
        let ends = parts[0].split(separator: "-", omittingEmptySubsequences: false)
        guard ends.count == 2, let first = Int(ends[0]), let last = Int(ends[1]), first <= last, last < size else { return nil }
        self.init(first..<last + 1, of: Cardinal(UInt(size)))
    }

    public var description: String {
        "bytes \(bytes.lowerBound)-\(bytes.upperBound - 1)/\(size)"
    }
}
