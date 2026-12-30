public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentV2DTODataAttributesSplitByPropertiesItems: Hashable, Sendable, JSON.Coded {
        public var columnName: String
        public var columnType: Datadog.ExperimentsExperimentV2DTODataAttributesSplitByPropertiesItems.ColumnType
        public var id: String
        public var name: String

        public init(columnName: String, columnType: Datadog.ExperimentsExperimentV2DTODataAttributesSplitByPropertiesItems.ColumnType, id: String, name: String) {
            self.columnName = columnName
            self.columnType = columnType
            self.id = id
            self.name = name
        }
    }
}

extension Datadog.ExperimentsExperimentV2DTODataAttributesSplitByPropertiesItems.ColumnType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "varchar": .varchar
            case "int": .int
            case "double": .double
            case "boolean": .boolean
            case "varchar_array": .varcharArray
            case "int_array": .intArray
            case "double_array": .doubleArray
            case "raw": .raw
            case "STRING": .string
            case "INTEGER": .integer
            case "FLOAT": .float
            case "BOOLEAN": .boolean2
            case "DATE": .date
            case "TIMESTAMP": .timestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .varchar: "varchar"
        case .int: "int"
        case .double: "double"
        case .boolean: "boolean"
        case .varcharArray: "varchar_array"
        case .intArray: "int_array"
        case .doubleArray: "double_array"
        case .raw: "raw"
        case .string: "STRING"
        case .integer: "INTEGER"
        case .float: "FLOAT"
        case .boolean2: "BOOLEAN"
        case .date: "DATE"
        case .timestamp: "TIMESTAMP"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentV2DTODataAttributesSplitByPropertiesItems {
    public enum ColumnType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case varchar
        case int
        case double
        case boolean
        case varcharArray
        case intArray
        case doubleArray
        case raw
        case string
        case integer
        case float
        case boolean2
        case date
        case timestamp
        case other(String)
    }
}
