public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitCoverageSummaryRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitCoverageSummaryRequestAttributes
        public let type: Datadog.CommitCoverageSummaryRequestData.TypeValue

        public init(attributes: Datadog.CommitCoverageSummaryRequestAttributes) {
            self.attributes = attributes
            self.type = .ciAppCoverageCommitSummaryRequest
        }

        private init(attributes: Datadog.CommitCoverageSummaryRequestAttributes, type: Datadog.CommitCoverageSummaryRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CommitCoverageSummaryRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitCoverageSummaryRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ciAppCoverageCommitSummaryRequest = "ci_app_coverage_commit_summary_request"
    }
}
