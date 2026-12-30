public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureCreateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var configurationRevision: String
        public var mode: Datadog.AiGatewayCaptureCreateRequestDataAttributes.Mode
        public var name: String
        public var scope: Datadog.AiGatewayCaptureScope
        public var confirmFullCapture: Bool?
        public var metadataCapture: [Datadog.AiGatewayCaptureCreateRequestDataAttributes.MetadataCapture]?
        public var operation: Datadog.AiGatewayCaptureCreateRequestDataAttributes.Operation?
        public var revision: Int64?

        public init(
            configurationRevision: String,
            mode: Datadog.AiGatewayCaptureCreateRequestDataAttributes.Mode,
            name: String,
            scope: Datadog.AiGatewayCaptureScope,
            confirmFullCapture: Bool? = nil,
            metadataCapture: [Datadog.AiGatewayCaptureCreateRequestDataAttributes.MetadataCapture]? = nil,
            operation: Datadog.AiGatewayCaptureCreateRequestDataAttributes.Operation? = nil,
            revision: Int64? = nil
        ) {
            self.configurationRevision = configurationRevision
            self.mode = mode
            self.name = name
            self.scope = scope
            self.confirmFullCapture = confirmFullCapture
            self.metadataCapture = metadataCapture
            self.operation = operation
            self.revision = revision
        }
    }
}

extension Datadog.AiGatewayCaptureCreateRequestDataAttributes.MetadataCapture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool_usage": .toolUsage
            case "tool_output_size": .toolOutputSize
            case "tool_names": .toolNames
            case "conversation_shape": .conversationShape
            case "input_size_by_role": .inputSizeByRole
            case "available_tools": .availableTools
            case "generation_settings": .generationSettings
            case "turn_classification": .turnClassification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolUsage: "tool_usage"
        case .toolOutputSize: "tool_output_size"
        case .toolNames: "tool_names"
        case .conversationShape: "conversation_shape"
        case .inputSizeByRole: "input_size_by_role"
        case .availableTools: "available_tools"
        case .generationSettings: "generation_settings"
        case .turnClassification: "turn_classification"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayCaptureCreateRequestDataAttributes.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metadata_only": .metadataOnly
            case "full_capture": .fullCapture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataOnly: "metadata_only"
        case .fullCapture: "full_capture"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayCaptureCreateRequestDataAttributes.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "replace": .replace
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .replace: "replace"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayCaptureCreateRequestDataAttributes {
    public enum MetadataCapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolUsage
        case toolOutputSize
        case toolNames
        case conversationShape
        case inputSizeByRole
        case availableTools
        case generationSettings
        case turnClassification
        case other(String)
    }
}

extension Datadog.AiGatewayCaptureCreateRequestDataAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataOnly
        case fullCapture
        case other(String)
    }
}

extension Datadog.AiGatewayCaptureCreateRequestDataAttributes {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case replace
        case delete
        case other(String)
    }
}
