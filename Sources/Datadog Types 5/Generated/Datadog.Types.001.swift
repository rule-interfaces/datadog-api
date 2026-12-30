public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCDiscoveryDocument: Hashable, Sendable, JSON.Coded {
        public var authorizationEndpoint: String
        public var idTokenSigningAlgValuesSupported: [String]
        public var issuer: String
        public var jwksUri: String
        public var responseTypesSupported: [String]
        public var subjectTypesSupported: [String]
        public var tokenEndpoint: String

        public init(
            authorizationEndpoint: String,
            idTokenSigningAlgValuesSupported: [String],
            issuer: String,
            jwksUri: String,
            responseTypesSupported: [String],
            subjectTypesSupported: [String],
            tokenEndpoint: String
        ) {
            self.authorizationEndpoint = authorizationEndpoint
            self.idTokenSigningAlgValuesSupported = idTokenSigningAlgValuesSupported
            self.issuer = issuer
            self.jwksUri = jwksUri
            self.responseTypesSupported = responseTypesSupported
            self.subjectTypesSupported = subjectTypesSupported
            self.tokenEndpoint = tokenEndpoint
        }
    }
}
