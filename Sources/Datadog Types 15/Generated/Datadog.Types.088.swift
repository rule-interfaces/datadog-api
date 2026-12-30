public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotaUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var droppingThreshold: Int32?
        public var enabled: Bool?
        public var limit: Int64?
        public var name: String?
        public var notificationThresholds: [Datadog.TelemetryQuotaNotificationThreshold]?
        public var samplingRate: Int32?
        public var samplingThreshold: Int32?

        public init(
            droppingThreshold: Int32? = nil,
            enabled: Bool? = nil,
            limit: Int64? = nil,
            name: String? = nil,
            notificationThresholds: [Datadog.TelemetryQuotaNotificationThreshold]? = nil,
            samplingRate: Int32? = nil,
            samplingThreshold: Int32? = nil
        ) {
            self.droppingThreshold = droppingThreshold
            self.enabled = enabled
            self.limit = limit
            self.name = name
            self.notificationThresholds = notificationThresholds
            self.samplingRate = samplingRate
            self.samplingThreshold = samplingThreshold
        }
    }
}
