public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineRenameFieldsProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var fields: [Datadog.ObservabilityPipelineRenameFieldsProcessorField]
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineRenameFieldsProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, fields: [Datadog.ObservabilityPipelineRenameFieldsProcessorField], id: String, include: String, displayName: String? = nil) {
            self.enabled = enabled
            self.fields = fields
            self.id = id
            self.include = include
            self.displayName = displayName
            self.type = .renameFields
        }

        private init(
            enabled: Bool,
            fields: [Datadog.ObservabilityPipelineRenameFieldsProcessorField],
            id: String,
            include: String,
            type: Datadog.ObservabilityPipelineRenameFieldsProcessor.TypeValue,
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

extension Datadog.ObservabilityPipelineRenameFieldsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineRenameFieldsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case renameFields = "rename_fields"
    }
}
