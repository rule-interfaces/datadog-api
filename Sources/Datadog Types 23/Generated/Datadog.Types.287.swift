public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetVersionHistoryAttributes: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var data: [String: Datadog.SecurityMonitoringDatasetVersionEntry]

        public init(count: Int64, data: [String: Datadog.SecurityMonitoringDatasetVersionEntry]) {
            self.count = count
            self.data = data
        }
    }
}
