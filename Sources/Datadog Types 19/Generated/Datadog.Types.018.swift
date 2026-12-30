public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotaCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TelemetryQuotaCreateAttributes
        public let type: Datadog.TelemetryQuotaCreateData.TypeValue

        public init(attributes: Datadog.TelemetryQuotaCreateAttributes) {
            self.attributes = attributes
            self.type = .telemetryQuota
        }

        private init(attributes: Datadog.TelemetryQuotaCreateAttributes, type: Datadog.TelemetryQuotaCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TelemetryQuotaCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TelemetryQuotaCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case telemetryQuota = "telemetry_quota"
    }
}
