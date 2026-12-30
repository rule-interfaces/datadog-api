public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyOverrideResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupPolicyOverrideData

        public init(data: Datadog.OrgGroupPolicyOverrideData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicySuggestionListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgGroupPolicySuggestionData]

        public init(data: [Datadog.OrgGroupPolicySuggestionData]) {
            self.data = data
        }
    }
}
