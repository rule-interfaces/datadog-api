public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingIngestionSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ErrorTrackingIngestionSummary

        public init(data: Datadog.ErrorTrackingIngestionSummary) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssueImpact

        public init(data: Datadog.IssueImpact) {
            self.data = data
        }
    }
}
