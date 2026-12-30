public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityPolicyData?

        public init(data: Datadog.ApplicationSecurityPolicyData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentPoliciesListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CloudWorkloadSecurityAgentPolicyData]?

        public init(data: [Datadog.CloudWorkloadSecurityAgentPolicyData]? = nil) {
            self.data = data
        }
    }
}
