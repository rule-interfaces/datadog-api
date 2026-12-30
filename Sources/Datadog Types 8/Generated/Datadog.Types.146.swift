import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthOauthClient: Hashable, Sendable, JSON.Coded {
        @Named("accessTokenUrl")
        public var accessTokenUrl: String
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String
        @Named("tokenApiAuthentication")
        public var tokenApiAuthentication: Datadog.SyntheticsBasicAuthOauthClient.TokenApiAuthentication
        public let type: Datadog.SyntheticsBasicAuthOauthClient.TypeValue
        public var audience: String?
        public var resource: String?
        public var scope: String?

        public init(
            accessTokenUrl: String,
            clientId: String,
            clientSecret: String,
            tokenApiAuthentication: Datadog.SyntheticsBasicAuthOauthClient.TokenApiAuthentication,
            audience: String? = nil,
            resource: String? = nil,
            scope: String? = nil
        ) {
            self.accessTokenUrl = accessTokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenApiAuthentication = tokenApiAuthentication
            self.audience = audience
            self.resource = resource
            self.scope = scope
            self.type = .oauthClient
        }

        private init(
            accessTokenUrl: String,
            clientId: String,
            clientSecret: String,
            tokenApiAuthentication: Datadog.SyntheticsBasicAuthOauthClient.TokenApiAuthentication,
            type: Datadog.SyntheticsBasicAuthOauthClient.TypeValue,
            audience: String?,
            resource: String?,
            scope: String?
        ) {
            self.accessTokenUrl = accessTokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenApiAuthentication = tokenApiAuthentication
            self.type = type
            self.audience = audience
            self.resource = resource
            self.scope = scope
        }
    }
}

extension Datadog.SyntheticsBasicAuthOauthClient.TokenApiAuthentication {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "header": .header
            case "body": .body
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "header"
        case .body: "body"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBasicAuthOauthClient.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBasicAuthOauthClient {
    public enum TokenApiAuthentication: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case body
        case other(String)
    }
}

extension Datadog.SyntheticsBasicAuthOauthClient {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthClient = "oauth-client"
    }
}
