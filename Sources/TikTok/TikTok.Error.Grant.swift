import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Error {
    @Coded(nulls: .omitted)
    @frozen public struct Grant: JSON.Coded, Hashable, Sendable {
        public var error: String
        @Named("error_description")
        @Absent("")
        public var description: String
        @Named("log_id")
        public var log: String?

        public init(error: String, description: String, log: String?) {
            self.error = error
            self.description = description
            self.log = log
        }
    }
}
