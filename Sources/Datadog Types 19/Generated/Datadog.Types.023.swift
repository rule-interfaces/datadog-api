public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowAssignmentGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceNowAssignmentGroupData]

        public init(data: [Datadog.ServiceNowAssignmentGroupData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowBusinessServicesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceNowBusinessServiceData]

        public init(data: [Datadog.ServiceNowBusinessServiceData]) {
            self.data = data
        }
    }
}
