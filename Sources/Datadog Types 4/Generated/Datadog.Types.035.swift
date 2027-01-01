public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentStatusPatchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var color: Datadog.IncidentStatusPatchDataAttributesRequest.Color?
        public var description: String?
        public var enabled: Bool?
        public var isDefault: Bool?
        public var ordinal: String?

        public init(color: Datadog.IncidentStatusPatchDataAttributesRequest.Color? = nil, description: String? = nil, enabled: Bool? = nil, isDefault: Bool? = nil, ordinal: String? = nil) {
            self.color = color
            self.description = description
            self.enabled = enabled
            self.isDefault = isDefault
            self.ordinal = ordinal
        }
    }
}

extension Datadog.IncidentStatusPatchDataAttributesRequest.Color {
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

extension Datadog.IncidentStatusPatchDataAttributesRequest {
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
