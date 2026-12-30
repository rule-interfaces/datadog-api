public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingIngestionTop: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var values: [Datadog.ErrorTrackingIngestionTopValue]

        public init(field: String, values: [Datadog.ErrorTrackingIngestionTopValue]) {
            self.field = field
            self.values = values
        }
    }
}
