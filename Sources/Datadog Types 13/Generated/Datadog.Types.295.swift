public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDedupeProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var fields: [String]
        public var id: String
        public var include: String
        public var mode: Datadog.ObservabilityPipelineDedupeProcessor.Mode
        public let type: Datadog.ObservabilityPipelineDedupeProcessor.TypeValue
        public var cache: Datadog.ObservabilityPipelineDedupeProcessorCache?
        public var displayName: String?

        public init(
            enabled: Bool,
            fields: [String],
            id: String,
            include: String,
            mode: Datadog.ObservabilityPipelineDedupeProcessor.Mode,
            cache: Datadog.ObservabilityPipelineDedupeProcessorCache? = nil,
            displayName: String? = nil
        ) {
            self.enabled = enabled
            self.fields = fields
            self.id = id
            self.include = include
            self.mode = mode
            self.cache = cache
            self.displayName = displayName
            self.type = .dedupe
        }

        private init(
            enabled: Bool,
            fields: [String],
            id: String,
            include: String,
            mode: Datadog.ObservabilityPipelineDedupeProcessor.Mode,
            type: Datadog.ObservabilityPipelineDedupeProcessor.TypeValue,
            cache: Datadog.ObservabilityPipelineDedupeProcessorCache?,
            displayName: String?
        ) {
            self.enabled = enabled
            self.fields = fields
            self.id = id
            self.include = include
            self.mode = mode
            self.type = type
            self.cache = cache
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineDedupeProcessor.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "match": .match
            case "ignore": .ignore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "match"
        case .ignore: "ignore"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineDedupeProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDedupeProcessor {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case ignore
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineDedupeProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dedupe
    }
}
