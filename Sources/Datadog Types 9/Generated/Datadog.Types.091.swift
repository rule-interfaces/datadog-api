public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureDeleteRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var configurationRevision: String
        public var revision: Int64
        public var confirmFullCapture: Bool?
        public var mode: Datadog.AiGatewayCaptureDeleteRequestDataAttributes.Mode?
        public var name: String?
        public var operation: Datadog.AiGatewayCaptureDeleteRequestDataAttributes.Operation?
        public var scope: Datadog.AiGatewayCaptureScope?

        public init(
            configurationRevision: String,
            revision: Int64,
            confirmFullCapture: Bool? = nil,
            mode: Datadog.AiGatewayCaptureDeleteRequestDataAttributes.Mode? = nil,
            name: String? = nil,
            operation: Datadog.AiGatewayCaptureDeleteRequestDataAttributes.Operation? = nil,
            scope: Datadog.AiGatewayCaptureScope? = nil
        ) {
            self.configurationRevision = configurationRevision
            self.revision = revision
            self.confirmFullCapture = confirmFullCapture
            self.mode = mode
            self.name = name
            self.operation = operation
            self.scope = scope
        }
    }
}

extension Datadog.AiGatewayCaptureDeleteRequestDataAttributes.Mode {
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

extension Datadog.AiGatewayCaptureDeleteRequestDataAttributes.Operation {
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

extension Datadog.AiGatewayCaptureDeleteRequestDataAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataOnly
        case fullCapture
        case other(String)
    }
}

extension Datadog.AiGatewayCaptureDeleteRequestDataAttributes {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case replace
        case delete
        case other(String)
    }
}
