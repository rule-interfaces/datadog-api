public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PRCoverageSummaryRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PRCoverageSummaryRequestAttributes
        public let type: Datadog.PRCoverageSummaryRequestData.TypeValue

        public init(attributes: Datadog.PRCoverageSummaryRequestAttributes) {
            self.attributes = attributes
            self.type = .ciAppCoveragePrSummaryRequest
        }

        private init(attributes: Datadog.PRCoverageSummaryRequestAttributes, type: Datadog.PRCoverageSummaryRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PRCoverageSummaryRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PRCoverageSummaryRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ciAppCoveragePrSummaryRequest = "ci_app_coverage_pr_summary_request"
    }
}
