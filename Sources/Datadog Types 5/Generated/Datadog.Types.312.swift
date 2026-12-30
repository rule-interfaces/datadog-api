public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricTagsProcessorRule: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.ObservabilityPipelineMetricTagsProcessorRule.Action
        public var include: String
        public var keys: [String]
        public let mode: Datadog.ObservabilityPipelineMetricTagsProcessorRule.Mode

        public init(action: Datadog.ObservabilityPipelineMetricTagsProcessorRule.Action, include: String, keys: [String]) {
            self.action = action
            self.include = include
            self.keys = keys
            self.mode = .filter
        }

        private init(action: Datadog.ObservabilityPipelineMetricTagsProcessorRule.Action, include: String, keys: [String], mode: Datadog.ObservabilityPipelineMetricTagsProcessorRule.Mode) {
            self.action = action
            self.include = include
            self.keys = keys
            self.mode = mode
        }
    }
}

extension Datadog.ObservabilityPipelineMetricTagsProcessorRule.Action {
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

extension Datadog.ObservabilityPipelineMetricTagsProcessorRule.Mode {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMetricTagsProcessorRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineMetricTagsProcessorRule {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filter
    }
}
