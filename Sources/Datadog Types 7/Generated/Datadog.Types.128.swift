import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleBulkDeleteResponseAttributes: Hashable, Sendable, JSON.Coded {
        @Named("deletedRules")
        public var deletedRules: [String]?
        @Named("failedRules")
        public var failedRules: [String]?

        public init(deletedRules: [String]? = nil, failedRules: [String]? = nil) {
            self.deletedRules = deletedRules
            self.failedRules = failedRules
        }
    }
}
