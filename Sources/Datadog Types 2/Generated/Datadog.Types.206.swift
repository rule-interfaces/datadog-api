public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRuleOptionsMonitor: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var duration: Int64?
        public var failOnNoData: Bool?
        public var failOnNoGroupsFound: Bool?
        public var warmup: Int64?

        public init(query: String, duration: Int64? = nil, failOnNoData: Bool? = nil, failOnNoGroupsFound: Bool? = nil, warmup: Int64? = nil) {
            self.query = query
            self.duration = duration
            self.failOnNoData = failOnNoData
            self.failOnNoGroupsFound = failOnNoGroupsFound
            self.warmup = warmup
        }
    }
}
