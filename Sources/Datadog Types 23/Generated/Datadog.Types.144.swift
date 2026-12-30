public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsBulkTriageUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var result: Datadog.SecurityMonitoringSignalsBulkTriageUpdateResult
        public var status: String
        public var type: String

        public init(result: Datadog.SecurityMonitoringSignalsBulkTriageUpdateResult, status: String, type: String) {
            self.result = result
            self.status = status
            self.type = type
        }
    }
}
