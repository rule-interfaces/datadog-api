public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigValidationResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var issues: [Datadog.AWSCcmConfigValidationIssue]

        public init(accountId: String, issues: [Datadog.AWSCcmConfigValidationIssue]) {
            self.accountId = accountId
            self.issues = issues
        }
    }
}
