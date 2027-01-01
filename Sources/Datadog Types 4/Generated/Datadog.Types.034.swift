public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentStatusDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.IncidentStatusDataAttributesRequest.Category
        public var color: Datadog.IncidentStatusDataAttributesRequest.Color
        public var name: String
        public var description: String?
        public var enabled: Bool?
        public var isDefault: Bool?
        public var ordinal: String?

        public init(
            category: Datadog.IncidentStatusDataAttributesRequest.Category,
            color: Datadog.IncidentStatusDataAttributesRequest.Color,
            name: String,
            description: String? = nil,
            enabled: Bool? = nil,
            isDefault: Bool? = nil,
            ordinal: String? = nil
        ) {
            self.category = category
            self.color = color
            self.name = name
            self.description = description
            self.enabled = enabled
            self.isDefault = isDefault
            self.ordinal = ordinal
        }
    }
}

extension Datadog.IncidentStatusDataAttributesRequest.Category {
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

extension Datadog.IncidentStatusDataAttributesRequest.Color {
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

extension Datadog.IncidentStatusDataAttributesRequest {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case resolved
        case completed
        case other(String)
    }
}

extension Datadog.IncidentStatusDataAttributesRequest {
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
