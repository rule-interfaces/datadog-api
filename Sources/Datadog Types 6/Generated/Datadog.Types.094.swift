public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialApplicationKeyAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var last4: String?
        public var lastUsedAt: String?
        public var name: String?
        public var scopes: [String]?

        public init(createdAt: String? = nil, last4: String? = nil, lastUsedAt: String? = nil, name: String? = nil, scopes: [String]? = nil) {
            self.createdAt = createdAt
            self.last4 = last4
            self.lastUsedAt = lastUsedAt
            self.name = name
            self.scopes = scopes
        }
    }
}
