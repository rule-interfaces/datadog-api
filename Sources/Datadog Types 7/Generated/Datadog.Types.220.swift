public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetColumn: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var type: String

        public init(column: String, type: String) {
            self.column = column
            self.type = type
        }
    }
}
