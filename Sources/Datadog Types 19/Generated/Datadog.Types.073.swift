public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalAssigneeUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSignalAssigneeUpdateAttributes

        public init(attributes: Datadog.SecurityMonitoringSignalAssigneeUpdateAttributes) {
            self.attributes = attributes
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalEntitiesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SignalEntitiesData

        public init(data: Datadog.SignalEntitiesData) {
            self.data = data
        }
    }
}
