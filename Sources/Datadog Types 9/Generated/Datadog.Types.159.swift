public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureOverrideResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var mode: Datadog.AiGatewayCaptureOverrideResponseDataAttributes.Mode
        public var name: String
        public var revision: Int64
        public var scope: Datadog.AiGatewayCaptureResponseScope
        public var metadataCapture: [Datadog.AiGatewayCaptureOverrideResponseDataAttributes.MetadataCapture]?
        public var scopeRestricted: Bool?

        public init(
            mode: Datadog.AiGatewayCaptureOverrideResponseDataAttributes.Mode,
            name: String,
            revision: Int64,
            scope: Datadog.AiGatewayCaptureResponseScope,
            metadataCapture: [Datadog.AiGatewayCaptureOverrideResponseDataAttributes.MetadataCapture]? = nil,
            scopeRestricted: Bool? = nil
        ) {
            self.mode = mode
            self.name = name
            self.revision = revision
            self.scope = scope
            self.metadataCapture = metadataCapture
            self.scopeRestricted = scopeRestricted
        }
    }
}

extension Datadog.AiGatewayCaptureOverrideResponseDataAttributes.MetadataCapture {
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

extension Datadog.AiGatewayCaptureOverrideResponseDataAttributes.Mode {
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

extension Datadog.AiGatewayCaptureOverrideResponseDataAttributes {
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

extension Datadog.AiGatewayCaptureOverrideResponseDataAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataOnly
        case fullCapture
        case other(String)
    }
}
