public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableFileSchemaItems: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var type: Datadog.ObservabilityPipelineEnrichmentTableFileSchemaItems.TypeValue

        public init(column: String, type: Datadog.ObservabilityPipelineEnrichmentTableFileSchemaItems.TypeValue) {
            self.column = column
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineEnrichmentTableFileSchemaItems.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "boolean": .boolean
            case "integer": .integer
            case "float": .float
            case "date": .date
            case "timestamp": .timestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .boolean: "boolean"
        case .integer: "integer"
        case .float: "float"
        case .date: "date"
        case .timestamp: "timestamp"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineEnrichmentTableFileSchemaItems {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case integer
        case float
        case date
        case timestamp
        case other(String)
    }
}
