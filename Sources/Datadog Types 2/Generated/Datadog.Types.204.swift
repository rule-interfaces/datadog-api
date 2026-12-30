public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleEvaluationConfiguration: Hashable, Sendable, JSON.Coded {
        public var allowedResources: [String]?
        public var duration: Int64?
        public var excludedResources: [String]?
        public var failOnNoData: Bool?
        public var failOnNoGroupsFound: Bool?
        public var monitorIds: [String]?
        public var query: String?
        public var warmup: Int64?

        public init(
            allowedResources: [String]? = nil,
            duration: Int64? = nil,
            excludedResources: [String]? = nil,
            failOnNoData: Bool? = nil,
            failOnNoGroupsFound: Bool? = nil,
            monitorIds: [String]? = nil,
            query: String? = nil,
            warmup: Int64? = nil
        ) {
            self.allowedResources = allowedResources
            self.duration = duration
            self.excludedResources = excludedResources
            self.failOnNoData = failOnNoData
            self.failOnNoGroupsFound = failOnNoGroupsFound
            self.monitorIds = monitorIds
            self.query = query
            self.warmup = warmup
        }
    }
}
