public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthClientRegistrationResponse: Hashable, Sendable, JSON.Coded {
        public var clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var clientName: String
        public var grantTypes: [Datadog.OAuthClientRegistrationResponse.GrantTypes]
        public var redirectUris: [String]
        public var responseTypes: [String]
        public var tokenEndpointAuthMethod: String

        public init(
            clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            clientName: String,
            grantTypes: [Datadog.OAuthClientRegistrationResponse.GrantTypes],
            redirectUris: [String],
            responseTypes: [String],
            tokenEndpointAuthMethod: String
        ) {
            self.clientId = clientId
            self.clientName = clientName
            self.grantTypes = grantTypes
            self.redirectUris = redirectUris
            self.responseTypes = responseTypes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        }
    }
}

extension Datadog.OAuthClientRegistrationResponse.GrantTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "refresh_token": .refreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .refreshToken: "refresh_token"
        case .other(let value): value
        }
    }
}

extension Datadog.OAuthClientRegistrationResponse {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}
