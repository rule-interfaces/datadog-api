public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayGovernanceReplaceAttributes: Hashable, Sendable, JSON.Coded {
        public var dataCaptureMode: Datadog.AiGatewayGovernanceReplaceAttributes.DataCaptureMode
        public var metadataCapture: [Datadog.AiGatewayGovernanceReplaceAttributes.MetadataCapture]?
        public var zdrMode: Datadog.AiGatewayGovernanceReplaceAttributes.ZdrMode?

        public init(
            dataCaptureMode: Datadog.AiGatewayGovernanceReplaceAttributes.DataCaptureMode,
            metadataCapture: [Datadog.AiGatewayGovernanceReplaceAttributes.MetadataCapture]? = nil,
            zdrMode: Datadog.AiGatewayGovernanceReplaceAttributes.ZdrMode? = nil
        ) {
            self.dataCaptureMode = dataCaptureMode
            self.metadataCapture = metadataCapture
            self.zdrMode = zdrMode
        }
    }
}

extension Datadog.AiGatewayGovernanceReplaceAttributes.DataCaptureMode {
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

extension Datadog.AiGatewayGovernanceReplaceAttributes.MetadataCapture {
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

extension Datadog.AiGatewayGovernanceReplaceAttributes.ZdrMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayGovernanceReplaceAttributes {
    public enum DataCaptureMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataOnly
        case fullCapture
        case other(String)
    }
}

extension Datadog.AiGatewayGovernanceReplaceAttributes {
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

extension Datadog.AiGatewayGovernanceReplaceAttributes {
    public enum ZdrMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case required
        case other(String)
    }
}
