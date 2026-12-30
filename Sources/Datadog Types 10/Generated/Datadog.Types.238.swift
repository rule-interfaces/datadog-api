public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRuleOptionsMonitorIds: Hashable, Sendable, JSON.Coded {
        public var monitorIds: [Datadog.DeploymentRuleOptionsMonitorId]
        public var duration: Int64?
        public var failOnNoData: Bool?
        public var failOnNoGroupsFound: Bool?
        public var warmup: Int64?

        public init(monitorIds: [Datadog.DeploymentRuleOptionsMonitorId], duration: Int64? = nil, failOnNoData: Bool? = nil, failOnNoGroupsFound: Bool? = nil, warmup: Int64? = nil) {
            self.monitorIds = monitorIds
            self.duration = duration
            self.failOnNoData = failOnNoData
            self.failOnNoGroupsFound = failOnNoGroupsFound
            self.warmup = warmup
        }
    }
}
