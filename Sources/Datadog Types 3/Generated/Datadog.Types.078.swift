public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateMetricSQLModelV2RequestDataAttributesMeasuresItems: Hashable, Sendable, JSON.Coded {
        public var columnName: String
        public var columnType: Datadog.ExperimentsCreateMetricSQLModelV2RequestDataAttributesMeasuresItems.ColumnType
        public var description: String?
        public var migrationMetadata: JSON?
        public var name: String?

        public init(
            columnName: String,
            columnType: Datadog.ExperimentsCreateMetricSQLModelV2RequestDataAttributesMeasuresItems.ColumnType,
            description: String? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil
        ) {
            self.columnName = columnName
            self.columnType = columnType
            self.description = description
            self.migrationMetadata = migrationMetadata
            self.name = name
        }
    }
}

extension Datadog.ExperimentsCreateMetricSQLModelV2RequestDataAttributesMeasuresItems.ColumnType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "INTEGER": .integer
            case "FLOAT": .float
            case "BOOLEAN": .boolean
            case "DATE": .date
            case "TIMESTAMP": .timestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .integer: "INTEGER"
        case .float: "FLOAT"
        case .boolean: "BOOLEAN"
        case .date: "DATE"
        case .timestamp: "TIMESTAMP"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsCreateMetricSQLModelV2RequestDataAttributesMeasuresItems {
    public enum ColumnType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case float
        case boolean
        case date
        case timestamp
        case other(String)
    }
}
