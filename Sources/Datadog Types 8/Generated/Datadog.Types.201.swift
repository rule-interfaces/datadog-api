public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBasicAuthJWTAddClaims: Hashable, Sendable, JSON.Coded {
        public var exp: Bool?
        public var iat: Bool?

        public init(exp: Bool? = nil, iat: Bool? = nil) {
            self.exp = exp
            self.iat = iat
        }
    }
}
