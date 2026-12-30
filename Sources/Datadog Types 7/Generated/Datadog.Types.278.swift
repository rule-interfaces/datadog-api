public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceLogCoverageQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var ruleQueryIndex: Int64
        public var ruleQueryName: String
        public var scope: Datadog.SecurityMonitoringBatchMigrationResourceLogCoverageQuery.Scope
        public var error: String?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var siemCount: Int64?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalCount: Int64?

        public init(
            query: String,
            ruleQueryIndex: Int64,
            ruleQueryName: String,
            scope: Datadog.SecurityMonitoringBatchMigrationResourceLogCoverageQuery.Scope,
            error: String? = nil,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            siemCount: Int64? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalCount: Int64? = nil
        ) {
            self.query = query
            self.ruleQueryIndex = ruleQueryIndex
            self.ruleQueryName = ruleQueryName
            self.scope = scope
            self.error = error
            self.from = from
            self.siemCount = siemCount
            self.to = to
            self.totalCount = totalCount
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceLogCoverageQuery.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rule_query": .ruleQuery
            case "log_source": .logSource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ruleQuery: "rule_query"
        case .logSource: "log_source"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceLogCoverageQuery {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ruleQuery
        case logSource
        case other(String)
    }
}
