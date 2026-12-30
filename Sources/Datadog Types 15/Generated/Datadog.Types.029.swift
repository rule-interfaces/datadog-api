public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSManagedPolicyValidationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSManagedPolicyValidationResponseData

        public init(data: Datadog.AWSManagedPolicyValidationResponseData) {
            self.data = data
        }
    }
}
