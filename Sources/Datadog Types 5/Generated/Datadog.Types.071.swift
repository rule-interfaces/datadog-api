public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct MetricAgentFilteringRuleSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var deploymentStatus: String
        public var enforcement: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: Int64
        public var modifiedByHandle: String?

        public init(
            count: Int64,
            deploymentStatus: String,
            enforcement: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: Int64,
            modifiedByHandle: String? = nil
        ) {
            self.count = count
            self.deploymentStatus = deploymentStatus
            self.enforcement = enforcement
            self.modifiedAt = modifiedAt
            self.name = name
            self.version = version
            self.modifiedByHandle = modifiedByHandle
        }
    }
}
