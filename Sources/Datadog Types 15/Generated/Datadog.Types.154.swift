public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureConfigurationResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var configurationRevision: String
        public var defaultMode: Datadog.AiGatewayCaptureConfigurationResponseDataAttributes.DefaultMode
        public var overrides: [Datadog.AiGatewayCaptureOverride]
        public var defaultMetadataCapture: [Datadog.AiGatewayCaptureConfigurationResponseDataAttributes.DefaultMetadataCapture]?

        public init(
            configurationRevision: String,
            defaultMode: Datadog.AiGatewayCaptureConfigurationResponseDataAttributes.DefaultMode,
            overrides: [Datadog.AiGatewayCaptureOverride],
            defaultMetadataCapture: [Datadog.AiGatewayCaptureConfigurationResponseDataAttributes.DefaultMetadataCapture]? = nil
        ) {
            self.configurationRevision = configurationRevision
            self.defaultMode = defaultMode
            self.overrides = overrides
            self.defaultMetadataCapture = defaultMetadataCapture
        }
    }
}

extension Datadog.AiGatewayCaptureConfigurationResponseDataAttributes.DefaultMetadataCapture {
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

extension Datadog.AiGatewayCaptureConfigurationResponseDataAttributes.DefaultMode {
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

extension Datadog.AiGatewayCaptureConfigurationResponseDataAttributes {
    public enum DefaultMetadataCapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Datadog.AiGatewayCaptureConfigurationResponseDataAttributes {
    public enum DefaultMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataOnly
        case fullCapture
        case other(String)
    }
}
