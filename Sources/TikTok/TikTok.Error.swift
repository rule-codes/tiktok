import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok {
    @Coded(nulls: .omitted)
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        @Absent("")
        public var code: String
        @Absent("")
        public var message: String
        @Named("log_id")
        public var log: String?

        public init(code: String, message: String, log: String?) {
            self.code = code
            self.message = message
            self.log = log
        }
    }
}

extension TikTok.Error {
    public static var ok: String { "ok" }

    public var refuses: Bool { !code.isEmpty && code != Self.ok }
}
