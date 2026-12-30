public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct IncidentUserDefinedFieldAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var displayName: String
        public var name: String
        public var required: Bool
        public var reserved: Bool
        public var category: Datadog.IncidentUserDefinedFieldAttributesResponse.Category?
        public var collected: Datadog.IncidentUserDefinedFieldAttributesResponse.Collected?
        public var defaultValue: String?
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: Datadog.IncidentUserDefinedFieldMetadata?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ordinal: String?
        public var tagKey: String?
        public var type: Int32?
        public var validValues: [Datadog.IncidentUserDefinedFieldValidValue]?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayName: String,
            name: String,
            required: Bool,
            reserved: Bool,
            category: Datadog.IncidentUserDefinedFieldAttributesResponse.Category? = nil,
            collected: Datadog.IncidentUserDefinedFieldAttributesResponse.Collected? = nil,
            defaultValue: String? = nil,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: Datadog.IncidentUserDefinedFieldMetadata? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ordinal: String? = nil,
            tagKey: String? = nil,
            type: Int32? = nil,
            validValues: [Datadog.IncidentUserDefinedFieldValidValue]? = nil
        ) {
            self.created = created
            self.displayName = displayName
            self.name = name
            self.required = required
            self.reserved = reserved
            self.category = category
            self.collected = collected
            self.defaultValue = defaultValue
            self.deleted = deleted
            self.metadata = metadata
            self.modified = modified
            self.ordinal = ordinal
            self.tagKey = tagKey
            self.type = type
            self.validValues = validValues
        }
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesResponse.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "what_happened": .whatHappened
            case "why_it_happened": .whyItHappened
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .whatHappened: "what_happened"
        case .whyItHappened: "why_it_happened"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesResponse.Collected {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "stable": .stable
            case "resolved": .resolved
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .stable: "stable"
        case .resolved: "resolved"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesResponse {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case whatHappened
        case whyItHappened
        case other(String)
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesResponse {
    public enum Collected: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case stable
        case resolved
        case completed
        case other(String)
    }
}
