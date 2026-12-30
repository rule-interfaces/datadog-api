public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var level: Int32?
        public var name: String?
        public var owner: String?
        public var scopeQuery: String?
        public var scorecardName: String?

        public init(description: String? = nil, enabled: Bool? = nil, level: Int32? = nil, name: String? = nil, owner: String? = nil, scopeQuery: String? = nil, scorecardName: String? = nil) {
            self.description = description
            self.enabled = enabled
            self.level = level
            self.name = name
            self.owner = owner
            self.scopeQuery = scopeQuery
            self.scorecardName = scorecardName
        }
    }
}
