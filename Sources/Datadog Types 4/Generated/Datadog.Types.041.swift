public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTimestampOverrideDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var timestampType: Datadog.IncidentTimestampOverrideDataAttributesRequest.TimestampType
        public var timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(timestampType: Datadog.IncidentTimestampOverrideDataAttributesRequest.TimestampType, timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.timestampType = timestampType
            self.timestampValue = timestampValue
        }
    }
}

extension Datadog.IncidentTimestampOverrideDataAttributesRequest.TimestampType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "detected": .detected
            case "resolved": .resolved
            case "declared": .declared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .detected: "detected"
        case .resolved: "resolved"
        case .declared: "declared"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentTimestampOverrideDataAttributesRequest {
    public enum TimestampType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case detected
        case resolved
        case declared
        case other(String)
    }
}
