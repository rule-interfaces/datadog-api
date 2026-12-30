public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldAttributesCreateRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Int32
        public var category: Datadog.IncidentUserDefinedFieldAttributesCreateRequest.Category?
        public var collected: Datadog.IncidentUserDefinedFieldAttributesCreateRequest.Collected?
        public var defaultValue: String?
        public var displayName: String?
        public var ordinal: String?
        public var required: Bool?
        public var tagKey: String?
        public var validValues: [Datadog.IncidentUserDefinedFieldValidValue]?

        public init(
            name: String,
            type: Int32,
            category: Datadog.IncidentUserDefinedFieldAttributesCreateRequest.Category? = nil,
            collected: Datadog.IncidentUserDefinedFieldAttributesCreateRequest.Collected? = nil,
            defaultValue: String? = nil,
            displayName: String? = nil,
            ordinal: String? = nil,
            required: Bool? = nil,
            tagKey: String? = nil,
            validValues: [Datadog.IncidentUserDefinedFieldValidValue]? = nil
        ) {
            self.name = name
            self.type = type
            self.category = category
            self.collected = collected
            self.defaultValue = defaultValue
            self.displayName = displayName
            self.ordinal = ordinal
            self.required = required
            self.tagKey = tagKey
            self.validValues = validValues
        }
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesCreateRequest.Category {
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

extension Datadog.IncidentUserDefinedFieldAttributesCreateRequest.Collected {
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

extension Datadog.IncidentUserDefinedFieldAttributesCreateRequest {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case whatHappened
        case whyItHappened
        case other(String)
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesCreateRequest {
    public enum Collected: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case stable
        case resolved
        case completed
        case other(String)
    }
}
