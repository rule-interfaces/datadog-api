public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSManagedPolicyValidationRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var managedPolicyName: String

        public init(accountId: String, managedPolicyName: String) {
            self.accountId = accountId
            self.managedPolicyName = managedPolicyName
        }
    }
}
