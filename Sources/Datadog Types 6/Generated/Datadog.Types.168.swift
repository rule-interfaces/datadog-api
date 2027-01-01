public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesResponseIncludedRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var scorecardName: String?

        public init(name: String? = nil, scorecardName: String? = nil) {
            self.name = name
            self.scorecardName = scorecardName
        }
    }
}
