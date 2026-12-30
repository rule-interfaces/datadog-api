public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsDatadogEntryPointFilter: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var columnType: Datadog.ExperimentsDatadogEntryPointFilter.ColumnType
        public var operation: Datadog.ExperimentsDatadogEntryPointFilter.Operation
        public var values: [String]

        public init(column: String, columnType: Datadog.ExperimentsDatadogEntryPointFilter.ColumnType, operation: Datadog.ExperimentsDatadogEntryPointFilter.Operation, values: [String]) {
            self.column = column
            self.columnType = columnType
            self.operation = operation
            self.values = values
        }
    }
}

extension Datadog.ExperimentsDatadogEntryPointFilter.ColumnType {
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

extension Datadog.ExperimentsDatadogEntryPointFilter.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "in": .`in`
            case "neq": .neq
            case "not_in": .notIn
            case "gte": .gte
            case "lte": .lte
            case "gt": .gt
            case "lt": .lt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .`in`: "in"
        case .neq: "neq"
        case .notIn: "not_in"
        case .gte: "gte"
        case .lte: "lte"
        case .gt: "gt"
        case .lt: "lt"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsDatadogEntryPointFilter {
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

extension Datadog.ExperimentsDatadogEntryPointFilter {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case `in`
        case neq
        case notIn
        case gte
        case lte
        case gt
        case lt
        case other(String)
    }
}
