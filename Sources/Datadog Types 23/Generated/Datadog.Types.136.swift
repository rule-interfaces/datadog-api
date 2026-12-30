public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackStatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringContentPackStateData]
        public var meta: Datadog.SecurityMonitoringContentPackStateMeta

        public init(data: [Datadog.SecurityMonitoringContentPackStateData], meta: Datadog.SecurityMonitoringContentPackStateMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
