public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountAccessTokenUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var scopes: [String]?

        public init(name: String? = nil, scopes: [String]? = nil) {
            self.name = name
            self.scopes = scopes
        }
    }
}
