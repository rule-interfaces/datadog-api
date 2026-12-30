public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMultipleRulesetsRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var includeTestingRules: Bool?
        public var includeTests: Bool?
        public var rulesets: [String]?

        public init(includeTestingRules: Bool? = nil, includeTests: Bool? = nil, rulesets: [String]? = nil) {
            self.includeTestingRules = includeTestingRules
            self.includeTests = includeTests
            self.rulesets = rulesets
        }
    }
}
