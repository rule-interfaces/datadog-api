public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineConfig: Hashable, Sendable, JSON.Coded {
        public var destinations: [Datadog.ObservabilityPipelineConfigDestinationItem]
        public var sources: [Datadog.ObservabilityPipelineConfigSourceItem]
        public var anomalyDetection: Datadog.ObservabilityPipelineAnomalyDetection?
        public var endToEndAcknowledgements: Bool?
        public var pipelineType: Datadog.ObservabilityPipelineConfig.PipelineType?
        public var processorGroups: [Datadog.ObservabilityPipelineConfigProcessorGroup]?
        public var processors: [Datadog.ObservabilityPipelineConfigProcessorGroup]?
        public var uiMetadata: String?
        public var useLegacySearchSyntax: Bool?

        public init(
            destinations: [Datadog.ObservabilityPipelineConfigDestinationItem],
            sources: [Datadog.ObservabilityPipelineConfigSourceItem],
            anomalyDetection: Datadog.ObservabilityPipelineAnomalyDetection? = nil,
            endToEndAcknowledgements: Bool? = nil,
            pipelineType: Datadog.ObservabilityPipelineConfig.PipelineType? = nil,
            processorGroups: [Datadog.ObservabilityPipelineConfigProcessorGroup]? = nil,
            processors: [Datadog.ObservabilityPipelineConfigProcessorGroup]? = nil,
            uiMetadata: String? = nil,
            useLegacySearchSyntax: Bool? = nil
        ) {
            self.destinations = destinations
            self.sources = sources
            self.anomalyDetection = anomalyDetection
            self.endToEndAcknowledgements = endToEndAcknowledgements
            self.pipelineType = pipelineType
            self.processorGroups = processorGroups
            self.processors = processors
            self.uiMetadata = uiMetadata
            self.useLegacySearchSyntax = useLegacySearchSyntax
        }
    }
}

extension Datadog.ObservabilityPipelineConfig.PipelineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "metrics": .metrics
            case "traces": .traces
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .metrics: "metrics"
        case .traces: "traces"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineConfig {
    public enum PipelineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case metrics
        case traces
        case other(String)
    }
}
