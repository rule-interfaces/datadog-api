public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsSchemaProcessor: Hashable, Sendable, JSON.Coded {
        public var mappers: [Datadog.LogsSchemaMapper]
        public var name: String
        public var schema: Datadog.LogsSchemaData
        public let type: Datadog.LogsSchemaProcessor.TypeValue
        public var isEnabled: Bool?

        public init(mappers: [Datadog.LogsSchemaMapper], name: String, schema: Datadog.LogsSchemaData, isEnabled: Bool? = nil) {
            self.mappers = mappers
            self.name = name
            self.schema = schema
            self.isEnabled = isEnabled
            self.type = .schemaProcessor
        }

        private init(mappers: [Datadog.LogsSchemaMapper], name: String, schema: Datadog.LogsSchemaData, type: Datadog.LogsSchemaProcessor.TypeValue, isEnabled: Bool?) {
            self.mappers = mappers
            self.name = name
            self.schema = schema
            self.type = type
            self.isEnabled = isEnabled
        }
    }
}

extension Datadog.LogsSchemaProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsSchemaProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schemaProcessor = "schema-processor"
    }
}
