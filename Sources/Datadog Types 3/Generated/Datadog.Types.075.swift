public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems: Hashable, Sendable, JSON.Coded {
        public var columnName: String
        public var columnType: Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems.ColumnType?
        public var name: String?

        public init(columnName: String, columnType: Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems.ColumnType? = nil, name: String? = nil) {
            self.columnName = columnName
            self.columnType = columnType
            self.name = name
        }
    }
}

extension Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems.ColumnType {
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
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems {
    public enum ColumnType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case varchar
        case int
        case double
        case boolean
        case varcharArray
        case intArray
        case doubleArray
        case raw
        case other(String)
    }
}
