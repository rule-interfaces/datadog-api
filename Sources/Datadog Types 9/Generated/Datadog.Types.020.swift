public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchCoverageSummaryRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.BranchCoverageSummaryRequestAttributes
        public let type: Datadog.BranchCoverageSummaryRequestData.TypeValue

        public init(attributes: Datadog.BranchCoverageSummaryRequestAttributes) {
            self.attributes = attributes
            self.type = .ciAppCoverageBranchSummaryRequest
        }

        private init(attributes: Datadog.BranchCoverageSummaryRequestAttributes, type: Datadog.BranchCoverageSummaryRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.BranchCoverageSummaryRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BranchCoverageSummaryRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ciAppCoverageBranchSummaryRequest = "ci_app_coverage_branch_summary_request"
    }
}
