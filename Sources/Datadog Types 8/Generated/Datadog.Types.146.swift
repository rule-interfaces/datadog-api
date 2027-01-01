import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthOauthROP: Hashable, Sendable, JSON.Coded {
        @Named("accessTokenUrl")
        public var accessTokenUrl: String
        public var password: String
        @Named("tokenApiAuthentication")
        public var tokenApiAuthentication: Datadog.SyntheticsBasicAuthOauthROP.TokenApiAuthentication
        public let type: Datadog.SyntheticsBasicAuthOauthROP.TypeValue
        public var username: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?
        public var resource: String?
        public var scope: String?

        public init(
            accessTokenUrl: String,
            password: String,
            tokenApiAuthentication: Datadog.SyntheticsBasicAuthOauthROP.TokenApiAuthentication,
            username: String,
            audience: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            resource: String? = nil,
            scope: String? = nil
        ) {
            self.accessTokenUrl = accessTokenUrl
            self.password = password
            self.tokenApiAuthentication = tokenApiAuthentication
            self.username = username
            self.audience = audience
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.resource = resource
            self.scope = scope
            self.type = .oauthRop
        }

        private init(
            accessTokenUrl: String,
            password: String,
            tokenApiAuthentication: Datadog.SyntheticsBasicAuthOauthROP.TokenApiAuthentication,
            type: Datadog.SyntheticsBasicAuthOauthROP.TypeValue,
            username: String,
            audience: String?,
            clientId: String?,
            clientSecret: String?,
            resource: String?,
            scope: String?
        ) {
            self.accessTokenUrl = accessTokenUrl
            self.password = password
            self.tokenApiAuthentication = tokenApiAuthentication
            self.type = type
            self.username = username
            self.audience = audience
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.resource = resource
            self.scope = scope
        }
    }
}

extension Datadog.SyntheticsBasicAuthOauthROP.TokenApiAuthentication {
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

extension Datadog.SyntheticsBasicAuthOauthROP.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBasicAuthOauthROP {
    public enum TokenApiAuthentication: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case body
        case other(String)
    }
}

extension Datadog.SyntheticsBasicAuthOauthROP {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthRop = "oauth-rop"
    }
}
