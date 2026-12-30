public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowInstancesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceNowInstanceData]

        public init(data: [Datadog.ServiceNowInstanceData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowUsersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceNowUserData]

        public init(data: [Datadog.ServiceNowUserData]) {
            self.data = data
        }
    }
}
