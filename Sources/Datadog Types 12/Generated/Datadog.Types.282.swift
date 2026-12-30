public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCaseLinearIssue: Hashable, Sendable, JSON.Coded {
        public var errorMessage: String?
        public var result: Datadog.IssueCaseLinearIssueResult?
        public var status: String?

        public init(errorMessage: String? = nil, result: Datadog.IssueCaseLinearIssueResult? = nil, status: String? = nil) {
            self.errorMessage = errorMessage
            self.result = result
            self.status = status
        }
    }
}
