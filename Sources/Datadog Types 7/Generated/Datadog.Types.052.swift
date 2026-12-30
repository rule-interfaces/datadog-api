import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleConvertBulkAttributes: Hashable, Sendable, JSON.Coded {
        @Named("ruleIds")
        public var ruleIds: [String]

        public init(ruleIds: [String]) {
            self.ruleIds = ruleIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHealthBatchGetRequestAttributes: Hashable, Sendable, JSON.Coded {
        @Named("ruleIds")
        public var ruleIds: [String]

        public init(ruleIds: [String]) {
            self.ruleIds = ruleIds
        }
    }
}
