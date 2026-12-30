public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalTriageUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringSignalTriageUpdateData

        public init(data: Datadog.SecurityMonitoringSignalTriageUpdateData) {
            self.data = data
        }
    }
}
