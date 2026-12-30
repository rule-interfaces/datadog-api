public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleMeta: Hashable, Sendable, JSON.Coded {
        public var agentCoveragePercent: Int64
        public var agentsWithLatestRuleCount: Int64
        public var deploymentFailure: Datadog.MetricTagAggregationRuleDeploymentFailure
        public var deploymentStatus: Datadog.MetricTagAggregationRuleMeta.DeploymentStatus
        public var page: Datadog.MetricTagAggregationRulePagination
        public var ruleName: String
        public var totalAgentCount: Int64
        public var updatedBy: String
        public var updatedTimestamp: Int64

        public init(
            agentCoveragePercent: Int64,
            agentsWithLatestRuleCount: Int64,
            deploymentFailure: Datadog.MetricTagAggregationRuleDeploymentFailure,
            deploymentStatus: Datadog.MetricTagAggregationRuleMeta.DeploymentStatus,
            page: Datadog.MetricTagAggregationRulePagination,
            ruleName: String,
            totalAgentCount: Int64,
            updatedBy: String,
            updatedTimestamp: Int64
        ) {
            self.agentCoveragePercent = agentCoveragePercent
            self.agentsWithLatestRuleCount = agentsWithLatestRuleCount
            self.deploymentFailure = deploymentFailure
            self.deploymentStatus = deploymentStatus
            self.page = page
            self.ruleName = ruleName
            self.totalAgentCount = totalAgentCount
            self.updatedBy = updatedBy
            self.updatedTimestamp = updatedTimestamp
        }
    }
}

extension Datadog.MetricTagAggregationRuleMeta.DeploymentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deployed": .deployed
            case "in_progress": .inProgress
            case "partially_deployed": .partiallyDeployed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deployed: "deployed"
        case .inProgress: "in_progress"
        case .partiallyDeployed: "partially_deployed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricTagAggregationRuleMeta {
    public enum DeploymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deployed
        case inProgress
        case partiallyDeployed
        case unknown
        case other(String)
    }
}
