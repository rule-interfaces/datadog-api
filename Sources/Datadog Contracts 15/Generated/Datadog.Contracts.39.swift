public import Datadog_Types
public import Datadog_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Register: Register.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.OAuthClientRegistrationResponse
        }
    }
}

extension DatadogContracts15.V2.Oauth2.Register: HTTP.Interface {}

extension DatadogContracts15.V2.Oauth2.Register.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/oauth2/register"
        HTTP.Body.json(DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts15.V2.Oauth2.Register {
    public enum RequestValues {}
}

extension DatadogContracts15.V2.Oauth2.Register.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var clientName: String
        public var redirectUris: [String]
        public var clientUri: String?
        public var grantTypes: [DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction.GrantTypes]?
        public var jwksUri: String?
        public var logoUri: String?
        public var policyUri: String?
        public var responseTypes: [String]?
        public var scope: String?
        public var tokenEndpointAuthMethod: String?
        public var tosUri: String?

        public init(
            clientName: String,
            redirectUris: [String],
            clientUri: String? = nil,
            grantTypes: [DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction.GrantTypes]? = nil,
            jwksUri: String? = nil,
            logoUri: String? = nil,
            policyUri: String? = nil,
            responseTypes: [String]? = nil,
            scope: String? = nil,
            tokenEndpointAuthMethod: String? = nil,
            tosUri: String? = nil
        ) {
            self.clientName = clientName
            self.redirectUris = redirectUris
            self.clientUri = clientUri
            self.grantTypes = grantTypes
            self.jwksUri = jwksUri
            self.logoUri = logoUri
            self.policyUri = policyUri
            self.responseTypes = responseTypes
            self.scope = scope
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tosUri = tosUri
        }
    }
}

extension DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction.GrantTypes {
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

extension DatadogContracts15.V2.Oauth2.Register.RequestValues.CallAsFunction {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}
