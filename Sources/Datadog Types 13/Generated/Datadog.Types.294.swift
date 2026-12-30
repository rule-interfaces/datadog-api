public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAddFieldsProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var fields: [Datadog.ObservabilityPipelineFieldValue]
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineAddFieldsProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, fields: [Datadog.ObservabilityPipelineFieldValue], id: String, include: String, displayName: String? = nil) {
            self.enabled = enabled
            self.fields = fields
            self.id = id
            self.include = include
            self.displayName = displayName
            self.type = .addFields
        }

        private init(
            enabled: Bool,
            fields: [Datadog.ObservabilityPipelineFieldValue],
            id: String,
            include: String,
            type: Datadog.ObservabilityPipelineAddFieldsProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.fields = fields
            self.id = id
            self.include = include
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineAddFieldsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAddFieldsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addFields = "add_fields"
    }
}
