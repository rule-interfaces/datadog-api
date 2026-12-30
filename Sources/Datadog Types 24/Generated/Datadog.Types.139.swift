public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageEmailAccessPolicyArrayResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.StatusPageEmailAccessPolicyData]
        public var included: [Datadog.StatusPageEmailAccessPolicyIncluded]?

        public init(data: [Datadog.StatusPageEmailAccessPolicyData], included: [Datadog.StatusPageEmailAccessPolicyIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
