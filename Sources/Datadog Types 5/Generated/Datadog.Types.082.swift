public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var deploymentStatus: Datadog.MetricTagAggregationRuleSummaryAttributes.DeploymentStatus
        public var ruleName: String
        public var updatedBy: String
        public var updatedTimestamp: Int64
        public var version: Int64

        public init(count: Int64, deploymentStatus: Datadog.MetricTagAggregationRuleSummaryAttributes.DeploymentStatus, ruleName: String, updatedBy: String, updatedTimestamp: Int64, version: Int64) {
            self.count = count
            self.deploymentStatus = deploymentStatus
            self.ruleName = ruleName
            self.updatedBy = updatedBy
            self.updatedTimestamp = updatedTimestamp
            self.version = version
        }
    }
}

extension Datadog.MetricTagAggregationRuleSummaryAttributes.DeploymentStatus {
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

extension Datadog.MetricTagAggregationRuleSummaryAttributes {
    public enum DeploymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deployed
        case inProgress
        case partiallyDeployed
        case unknown
        case other(String)
    }
}
