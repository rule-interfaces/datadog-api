public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceLogCoverage: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var queries: [Datadog.SecurityMonitoringBatchMigrationResourceLogCoverageQuery]

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, queries: [Datadog.SecurityMonitoringBatchMigrationResourceLogCoverageQuery]) {
            self.createdAt = createdAt
            self.queries = queries
        }
    }
}
