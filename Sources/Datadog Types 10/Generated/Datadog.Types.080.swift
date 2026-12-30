public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeValue: Hashable, Sendable, JSON.Coded {
        public var isMulti: Bool
        public var type: Datadog.CustomAttributeValue.TypeValue
        public var value: Datadog.CustomAttributeValuesUnion

        public init(isMulti: Bool, type: Datadog.CustomAttributeValue.TypeValue, value: Datadog.CustomAttributeValuesUnion) {
            self.isMulti = isMulti
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.CustomAttributeValue.TypeValue {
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

extension Datadog.CustomAttributeValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case text
        case number
        case select
        case user
        case other(String)
    }
}
