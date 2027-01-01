public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2DataAttributesSchemaFieldsItems: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.TableResultV2DataAttributesSchemaFieldsItems.TypeValue

        public init(name: String, type: Datadog.TableResultV2DataAttributesSchemaFieldsItems.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.TableResultV2DataAttributesSchemaFieldsItems.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "INT32": .int32
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .int32: "INT32"
        case .other(let value): value
        }
    }
}

extension Datadog.TableResultV2DataAttributesSchemaFieldsItems {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case int32
        case other(String)
    }
}
