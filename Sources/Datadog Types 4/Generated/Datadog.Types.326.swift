import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputSchemaParameters: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.InputSchemaParameters.TypeValue
        @Named("allowExtraValues")
        public var allowExtraValues: Bool?
        @Named("allowedValues")
        public var allowedValues: JSON?
        @Named("defaultValue")
        public var defaultValue: JSON?
        public var description: String?
        public var label: String?

        public init(
            name: String,
            type: Datadog.InputSchemaParameters.TypeValue,
            allowExtraValues: Bool? = nil,
            allowedValues: JSON? = nil,
            defaultValue: JSON? = nil,
            description: String? = nil,
            label: String? = nil
        ) {
            self.name = name
            self.type = type
            self.allowExtraValues = allowExtraValues
            self.allowedValues = allowedValues
            self.defaultValue = defaultValue
            self.description = description
            self.label = label
        }
    }
}

extension Datadog.InputSchemaParameters.TypeValue {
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

extension Datadog.InputSchemaParameters {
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
