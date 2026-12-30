import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthJWT: Hashable, Sendable, JSON.Coded {
        public var algorithm: Datadog.SyntheticsBasicAuthJWT.Algorithm
        public var payload: String
        public var secret: String
        public let type: Datadog.SyntheticsBasicAuthJWT.TypeValue
        @Named("addClaims")
        public var addClaims: Datadog.SyntheticsBasicAuthJWTAddClaims?
        @Named("expiresIn")
        public var expiresIn: Int64?
        public var header: String?
        @Named("tokenPrefix")
        public var tokenPrefix: String?

        public init(
            algorithm: Datadog.SyntheticsBasicAuthJWT.Algorithm,
            payload: String,
            secret: String,
            addClaims: Datadog.SyntheticsBasicAuthJWTAddClaims? = nil,
            expiresIn: Int64? = nil,
            header: String? = nil,
            tokenPrefix: String? = nil
        ) {
            self.algorithm = algorithm
            self.payload = payload
            self.secret = secret
            self.addClaims = addClaims
            self.expiresIn = expiresIn
            self.header = header
            self.tokenPrefix = tokenPrefix
            self.type = .jwt
        }

        private init(
            algorithm: Datadog.SyntheticsBasicAuthJWT.Algorithm,
            payload: String,
            secret: String,
            type: Datadog.SyntheticsBasicAuthJWT.TypeValue,
            addClaims: Datadog.SyntheticsBasicAuthJWTAddClaims?,
            expiresIn: Int64?,
            header: String?,
            tokenPrefix: String?
        ) {
            self.algorithm = algorithm
            self.payload = payload
            self.secret = secret
            self.type = type
            self.addClaims = addClaims
            self.expiresIn = expiresIn
            self.header = header
            self.tokenPrefix = tokenPrefix
        }
    }
}

extension Datadog.SyntheticsBasicAuthJWT.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "RS256": .rs256
            case "ES256": .es256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .rs256: "RS256"
        case .es256: "ES256"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBasicAuthJWT.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBasicAuthJWT {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case rs256
        case es256
        case other(String)
    }
}

extension Datadog.SyntheticsBasicAuthJWT {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwt
    }
}
