import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputSchemaParameters: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.OutputSchemaParameters.TypeValue
        @Named("defaultValue")
        public var defaultValue: JSON?
        public var description: String?
        public var label: String?
        public var value: JSON?

        public init(name: String, type: Datadog.OutputSchemaParameters.TypeValue, defaultValue: JSON? = nil, description: String? = nil, label: String? = nil, value: JSON? = nil) {
            self.name = name
            self.type = type
            self.defaultValue = defaultValue
            self.description = description
            self.label = label
            self.value = value
        }
    }
}

extension Datadog.OutputSchemaParameters.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "NUMBER": .number
            case "BOOLEAN": .boolean
            case "OBJECT": .object
            case "ARRAY_STRING": .arrayString
            case "ARRAY_NUMBER": .arrayNumber
            case "ARRAY_BOOLEAN": .arrayBoolean
            case "ARRAY_OBJECT": .arrayObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .number: "NUMBER"
        case .boolean: "BOOLEAN"
        case .object: "OBJECT"
        case .arrayString: "ARRAY_STRING"
        case .arrayNumber: "ARRAY_NUMBER"
        case .arrayBoolean: "ARRAY_BOOLEAN"
        case .arrayObject: "ARRAY_OBJECT"
        case .other(let value): value
        }
    }
}

extension Datadog.OutputSchemaParameters {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case object
        case arrayString
        case arrayNumber
        case arrayBoolean
        case arrayObject
        case other(String)
    }
}
