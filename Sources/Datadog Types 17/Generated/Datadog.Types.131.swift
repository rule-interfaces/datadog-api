public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImportRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var declared: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var detected: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: [String: Datadog.IncidentImportFieldAttributes]?
        public var incidentTypeUuid: String?
        public var resolved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Datadog.IncidentImportRequestAttributes.Visibility?

        public init(
            title: String,
            declared: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            detected: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: [String: Datadog.IncidentImportFieldAttributes]? = nil,
            incidentTypeUuid: String? = nil,
            resolved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: Datadog.IncidentImportRequestAttributes.Visibility? = nil
        ) {
            self.title = title
            self.declared = declared
            self.detected = detected
            self.fields = fields
            self.incidentTypeUuid = incidentTypeUuid
            self.resolved = resolved
            self.visibility = visibility
        }
    }
}

extension Datadog.IncidentImportRequestAttributes.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentImportRequestAttributes {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case `private`
        case other(String)
    }
}
