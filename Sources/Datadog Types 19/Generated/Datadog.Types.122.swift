public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryQuotaData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TelemetryQuotaAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.TelemetryQuotaData.TypeValue

        public init(attributes: Datadog.TelemetryQuotaAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .telemetryQuota
        }

        private init(attributes: Datadog.TelemetryQuotaAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.TelemetryQuotaData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TelemetryQuotaData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TelemetryQuotaData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case telemetryQuota = "telemetry_quota"
    }
}
