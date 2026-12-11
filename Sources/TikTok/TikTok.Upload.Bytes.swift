public import Coder

extension TikTok.Upload {
    @frozen public struct Bytes: Sendable, Hashable {
        public init() {}
    }
}

extension TikTok.Upload.Bytes: Coding {
    public typealias Input = ArraySlice<Byte>

    public typealias Output = [Byte]

    public typealias Buffer = [Byte]

    public typealias Failure = Never

    public typealias Body = Never

    public func parse(_ input: inout ArraySlice<Byte>) -> [Byte] {
        let bytes = Array(input)
        input = input[input.endIndex...]
        return bytes
    }

    public func serialize(_ output: [Byte], into buffer: inout [Byte]) {
        buffer.append(contentsOf: output)
    }
}
