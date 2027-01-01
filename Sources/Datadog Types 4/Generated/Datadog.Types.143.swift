public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTimestampOverrideDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var incidentId: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timestampType: Datadog.IncidentTimestampOverrideDataAttributesResponse.TimestampType
        public var timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            incidentId: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            timestampType: Datadog.IncidentTimestampOverrideDataAttributesResponse.TimestampType,
            timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.incidentId = incidentId
            self.modifiedAt = modifiedAt
            self.timestampType = timestampType
            self.timestampValue = timestampValue
            self.deletedAt = deletedAt
        }
    }
}

extension Datadog.IncidentTimestampOverrideDataAttributesResponse.TimestampType {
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

extension Datadog.IncidentTimestampOverrideDataAttributesResponse {
    public enum TimestampType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case detected
        case resolved
        case declared
        case other(String)
    }
}
