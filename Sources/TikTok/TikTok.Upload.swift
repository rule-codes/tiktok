public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_9110
public import Interface

extension TikTok {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func send(
                _ part: [Byte],
                range: TikTok.Upload.Range,
                type: IETF.RFC.`9110`.MediaType,
                to address: IETF.RFC.`3986`.URI
            ) async throws(TikTok.Failure) -> TikTok.Upload.Receipt
        }
    }
}

extension TikTok.Upload: HTTP.Interface {}

extension TikTok.Upload {
    public static var minimum: Cardinal { Cardinal(UInt(5 * 1_048_576)) }

    public static var maximum: Cardinal { Cardinal(UInt(64 * 1_048_576)) }

    public static func chunk(_ part: Cardinal, size: Cardinal) -> Cardinal {
        size < minimum ? size : min(max(part, minimum), maximum, size)
    }

    public static func parts(of part: Cardinal, size: Cardinal) -> [Swift.Range<Int>] {
        let chunk = Int(bitPattern: chunk(part, size: size))
        let size = Int(bitPattern: size)
        let count = max(size / max(chunk, 1), 1)
        return (0..<count).map { index in index * chunk..<(index == count - 1 ? size : (index + 1) * chunk) }
    }
}
