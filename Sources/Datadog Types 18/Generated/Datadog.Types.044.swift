public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConfigGetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgConfigRead

        public init(data: Datadog.OrgConfigRead) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyConfigListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgGroupPolicyConfigData]

        public init(data: [Datadog.OrgGroupPolicyConfigData]) {
            self.data = data
        }
    }
}
