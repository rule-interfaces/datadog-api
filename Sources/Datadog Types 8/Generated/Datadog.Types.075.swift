public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotaNotificationThreshold: Hashable, Sendable, JSON.Coded {
        public var targets: [String]
        public var threshold: Int32

        public init(targets: [String], threshold: Int32) {
            self.targets = targets
            self.threshold = threshold
        }
    }
}
