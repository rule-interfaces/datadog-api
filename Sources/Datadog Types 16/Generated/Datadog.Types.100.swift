public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var displayName: String?
        public var mapFrom: String?
        public var type: Datadog.CustomAttributeConfigUpdateAttributes.TypeValue?
        public var typeData: Datadog.CustomAttributeTypeData?

        public init(
            description: String? = nil,
            displayName: String? = nil,
            mapFrom: String? = nil,
            type: Datadog.CustomAttributeConfigUpdateAttributes.TypeValue? = nil,
            typeData: Datadog.CustomAttributeTypeData? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.mapFrom = mapFrom
            self.type = type
            self.typeData = typeData
        }
    }
}

extension Datadog.CustomAttributeConfigUpdateAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL": .url
            case "TEXT": .text
            case "NUMBER": .number
            case "SELECT": .select
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "URL"
        case .text: "TEXT"
        case .number: "NUMBER"
        case .select: "SELECT"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Datadog.CustomAttributeConfigUpdateAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case text
        case number
        case select
        case user
        case other(String)
    }
}
