public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension TikTok.OAuth {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            func token(_ grant: TikTok.OAuth.Grant) async throws(TikTok.Failure) -> TikTok.OAuth.Token
        }
    }
}

extension TikTok.OAuth.API: HTTP.Interface {}

extension TikTok.OAuth.API.Token.Input: JSON.Coded {}
