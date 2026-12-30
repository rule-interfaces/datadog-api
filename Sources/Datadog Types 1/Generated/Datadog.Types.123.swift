public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayGovernanceAttributes: Hashable, Sendable, JSON.Coded {
        public var dataCaptureMode: Datadog.AiGatewayGovernanceAttributes.DataCaptureMode
        public var metadataCapture: [Datadog.AiGatewayGovernanceAttributes.MetadataCapture]?
        public var zdrMode: Datadog.AiGatewayGovernanceAttributes.ZdrMode?

        public init(
            dataCaptureMode: Datadog.AiGatewayGovernanceAttributes.DataCaptureMode,
            metadataCapture: [Datadog.AiGatewayGovernanceAttributes.MetadataCapture]? = nil,
            zdrMode: Datadog.AiGatewayGovernanceAttributes.ZdrMode? = nil
        ) {
            self.dataCaptureMode = dataCaptureMode
            self.metadataCapture = metadataCapture
            self.zdrMode = zdrMode
        }
    }
}

extension Datadog.AiGatewayGovernanceAttributes.DataCaptureMode {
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

extension Datadog.AiGatewayGovernanceAttributes.MetadataCapture {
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

extension Datadog.AiGatewayGovernanceAttributes.ZdrMode {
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

extension Datadog.AiGatewayGovernanceAttributes {
    public enum DataCaptureMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataOnly
        case fullCapture
        case other(String)
    }
}

extension Datadog.AiGatewayGovernanceAttributes {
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

extension Datadog.AiGatewayGovernanceAttributes {
    public enum ZdrMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case required
        case other(String)
    }
}
