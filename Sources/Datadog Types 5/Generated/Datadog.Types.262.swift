public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatadogTagsProcessor: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.ObservabilityPipelineDatadogTagsProcessor.Action
        public var enabled: Bool
        public var id: String
        public var include: String
        public var keys: [String]
        public let mode: Datadog.ObservabilityPipelineDatadogTagsProcessor.Mode
        public let type: Datadog.ObservabilityPipelineDatadogTagsProcessor.TypeValue
        public var displayName: String?

        public init(action: Datadog.ObservabilityPipelineDatadogTagsProcessor.Action, enabled: Bool, id: String, include: String, keys: [String], displayName: String? = nil) {
            self.action = action
            self.enabled = enabled
            self.id = id
            self.include = include
            self.keys = keys
            self.displayName = displayName
            self.mode = .filter
            self.type = .datadogTags
        }

        private init(
            action: Datadog.ObservabilityPipelineDatadogTagsProcessor.Action,
            enabled: Bool,
            id: String,
            include: String,
            keys: [String],
            mode: Datadog.ObservabilityPipelineDatadogTagsProcessor.Mode,
            type: Datadog.ObservabilityPipelineDatadogTagsProcessor.TypeValue,
            displayName: String?
        ) {
            self.action = action
            self.enabled = enabled
            self.id = id
            self.include = include
            self.keys = keys
            self.mode = mode
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineDatadogTagsProcessor.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .exclude: "exclude"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineDatadogTagsProcessor.Mode {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDatadogTagsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDatadogTagsProcessor {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineDatadogTagsProcessor {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filter
    }
}

extension Datadog.ObservabilityPipelineDatadogTagsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogTags = "datadog_tags"
    }
}
