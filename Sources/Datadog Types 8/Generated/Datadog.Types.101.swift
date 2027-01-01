public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSuiteOptions: Hashable, Sendable, JSON.Coded {
        public var alertingThreshold: Double?

        public init(alertingThreshold: Double? = nil) {
            self.alertingThreshold = alertingThreshold
        }
    }
}
