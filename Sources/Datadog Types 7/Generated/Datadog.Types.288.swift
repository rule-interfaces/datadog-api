public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetVersionFieldChange: Hashable, Sendable, JSON.Coded {
        public var current: JSON
        public var field: String
        public var previous: JSON

        public init(current: JSON, field: String, previous: JSON) {
            self.current = current
            self.field = field
            self.previous = previous
        }
    }
}
