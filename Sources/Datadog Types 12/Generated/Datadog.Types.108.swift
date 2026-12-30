public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct MetricAgentFilteringRuleMeta: Hashable, Sendable, JSON.Coded {
        public var agentCoveragePercent: Int64
        public var agentsWithLatestRuleCount: Int64
        public var deploymentFailure: Datadog.MetricAgentFilteringDeploymentFailure
        public var deploymentStatus: String
        public var enforcement: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var page: Datadog.MetricFilteringPagination
        public var totalAgentCount: Int64
        public var version: Int64
        public var modifiedByHandle: String?

        public init(
            agentCoveragePercent: Int64,
            agentsWithLatestRuleCount: Int64,
            deploymentFailure: Datadog.MetricAgentFilteringDeploymentFailure,
            deploymentStatus: String,
            enforcement: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            page: Datadog.MetricFilteringPagination,
            totalAgentCount: Int64,
            version: Int64,
            modifiedByHandle: String? = nil
        ) {
            self.agentCoveragePercent = agentCoveragePercent
            self.agentsWithLatestRuleCount = agentsWithLatestRuleCount
            self.deploymentFailure = deploymentFailure
            self.deploymentStatus = deploymentStatus
            self.enforcement = enforcement
            self.modifiedAt = modifiedAt
            self.name = name
            self.page = page
            self.totalAgentCount = totalAgentCount
            self.version = version
            self.modifiedByHandle = modifiedByHandle
        }
    }
}
