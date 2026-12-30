public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsDecoderProcessor: Hashable, Sendable, JSON.Coded {
        public var binaryToTextEncoding: Datadog.LogsDecoderProcessor.BinaryToTextEncoding
        public var inputRepresentation: Datadog.LogsDecoderProcessor.InputRepresentation
        public var source: String
        public var target: String
        public let type: Datadog.LogsDecoderProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(
            binaryToTextEncoding: Datadog.LogsDecoderProcessor.BinaryToTextEncoding,
            inputRepresentation: Datadog.LogsDecoderProcessor.InputRepresentation,
            source: String,
            target: String,
            isEnabled: Bool? = nil,
            name: String? = nil
        ) {
            self.binaryToTextEncoding = binaryToTextEncoding
            self.inputRepresentation = inputRepresentation
            self.source = source
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.type = .decoderProcessor
        }

        private init(
            binaryToTextEncoding: Datadog.LogsDecoderProcessor.BinaryToTextEncoding,
            inputRepresentation: Datadog.LogsDecoderProcessor.InputRepresentation,
            source: String,
            target: String,
            type: Datadog.LogsDecoderProcessor.TypeValue,
            isEnabled: Bool?,
            name: String?
        ) {
            self.binaryToTextEncoding = binaryToTextEncoding
            self.inputRepresentation = inputRepresentation
            self.source = source
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.LogsDecoderProcessor.BinaryToTextEncoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base64": .base64
            case "base16": .base16
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base64: "base64"
        case .base16: "base16"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsDecoderProcessor.InputRepresentation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "utf_8": .utf8
            case "integer": .integer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .utf8: "utf_8"
        case .integer: "integer"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsDecoderProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsDecoderProcessor {
    public enum BinaryToTextEncoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base64
        case base16
        case other(String)
    }
}

extension Datadog.LogsDecoderProcessor {
    public enum InputRepresentation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case utf8
        case integer
        case other(String)
    }
}

extension Datadog.LogsDecoderProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decoderProcessor = "decoder-processor"
    }
}
