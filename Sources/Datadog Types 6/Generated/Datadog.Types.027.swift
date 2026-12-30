public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PRCoverageSummaryRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var prNumber: Int64
        public var repositoryUrl: String

        public init(prNumber: Int64, repositoryUrl: String) {
            self.prNumber = prNumber
            self.repositoryUrl = repositoryUrl
        }
    }
}
