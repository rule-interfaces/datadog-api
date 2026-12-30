public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldAttributesUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.IncidentUserDefinedFieldAttributesUpdateRequest.Category?
        public var collected: Datadog.IncidentUserDefinedFieldAttributesUpdateRequest.Collected?
        public var defaultValue: String?
        public var displayName: String?
        public var ordinal: String?
        public var required: Bool?
        public var validValues: [Datadog.IncidentUserDefinedFieldValidValue]?

        public init(
            category: Datadog.IncidentUserDefinedFieldAttributesUpdateRequest.Category? = nil,
            collected: Datadog.IncidentUserDefinedFieldAttributesUpdateRequest.Collected? = nil,
            defaultValue: String? = nil,
            displayName: String? = nil,
            ordinal: String? = nil,
            required: Bool? = nil,
            validValues: [Datadog.IncidentUserDefinedFieldValidValue]? = nil
        ) {
            self.category = category
            self.collected = collected
            self.defaultValue = defaultValue
            self.displayName = displayName
            self.ordinal = ordinal
            self.required = required
            self.validValues = validValues
        }
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesUpdateRequest.Category {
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

extension Datadog.IncidentUserDefinedFieldAttributesUpdateRequest.Collected {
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

extension Datadog.IncidentUserDefinedFieldAttributesUpdateRequest {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case whatHappened
        case whyItHappened
        case other(String)
    }
}

extension Datadog.IncidentUserDefinedFieldAttributesUpdateRequest {
    public enum Collected: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case stable
        case resolved
        case completed
        case other(String)
    }
}
