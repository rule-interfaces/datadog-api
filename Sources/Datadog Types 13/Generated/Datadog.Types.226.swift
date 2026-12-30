public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupFindings: Hashable, Sendable, JSON.Coded {
        public var bySeverity: Datadog.RemediationGroupFindingsBySeverity
        public var query: String
        public var total: Int64

        public init(bySeverity: Datadog.RemediationGroupFindingsBySeverity, query: String, total: Int64) {
            self.bySeverity = bySeverity
            self.query = query
            self.total = total
        }
    }
}
