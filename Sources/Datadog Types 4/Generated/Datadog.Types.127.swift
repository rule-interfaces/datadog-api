public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentStatusDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.IncidentStatusDataAttributesResponse.Category
        public var color: Datadog.IncidentStatusDataAttributesResponse.Color
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var displayName: String
        public var enabled: Bool
        public var isDefault: Bool
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var ordinal: String?

        public init(
            category: Datadog.IncidentStatusDataAttributesResponse.Category,
            color: Datadog.IncidentStatusDataAttributesResponse.Color,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayName: String,
            enabled: Bool,
            isDefault: Bool,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            ordinal: String? = nil
        ) {
            self.category = category
            self.color = color
            self.createdAt = createdAt
            self.displayName = displayName
            self.enabled = enabled
            self.isDefault = isDefault
            self.modifiedAt = modifiedAt
            self.name = name
            self.archivedAt = archivedAt
            self.description = description
            self.ordinal = ordinal
        }
    }
}

extension Datadog.IncidentStatusDataAttributesResponse.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "resolved": .resolved
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .resolved: "resolved"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentStatusDataAttributesResponse.Color {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "red": .red
            case "amber": .amber
            case "orange": .orange
            case "yellow": .yellow
            case "green": .green
            case "purple": .purple
            case "grey": .grey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .red: "red"
        case .amber: "amber"
        case .orange: "orange"
        case .yellow: "yellow"
        case .green: "green"
        case .purple: "purple"
        case .grey: "grey"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentStatusDataAttributesResponse {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case resolved
        case completed
        case other(String)
    }
}

extension Datadog.IncidentStatusDataAttributesResponse {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case red
        case amber
        case orange
        case yellow
        case green
        case purple
        case grey
        case other(String)
    }
}
