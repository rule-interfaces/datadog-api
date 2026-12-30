public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineQuotaProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var limit: Datadog.ObservabilityPipelineQuotaProcessorLimit
        public var name: String
        public let type: Datadog.ObservabilityPipelineQuotaProcessor.TypeValue
        public var displayName: String?
        public var dropEvents: Bool?
        public var ignoreWhenMissingPartitions: Bool?
        public var overflowAction: Datadog.ObservabilityPipelineQuotaProcessor.OverflowAction?
        public var overrides: [Datadog.ObservabilityPipelineQuotaProcessorOverride]?
        public var partitionFields: [String]?
        public var tooManyBucketsAction: Datadog.ObservabilityPipelineQuotaProcessor.TooManyBucketsAction?

        public init(
            enabled: Bool,
            id: String,
            include: String,
            limit: Datadog.ObservabilityPipelineQuotaProcessorLimit,
            name: String,
            displayName: String? = nil,
            dropEvents: Bool? = nil,
            ignoreWhenMissingPartitions: Bool? = nil,
            overflowAction: Datadog.ObservabilityPipelineQuotaProcessor.OverflowAction? = nil,
            overrides: [Datadog.ObservabilityPipelineQuotaProcessorOverride]? = nil,
            partitionFields: [String]? = nil,
            tooManyBucketsAction: Datadog.ObservabilityPipelineQuotaProcessor.TooManyBucketsAction? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.limit = limit
            self.name = name
            self.displayName = displayName
            self.dropEvents = dropEvents
            self.ignoreWhenMissingPartitions = ignoreWhenMissingPartitions
            self.overflowAction = overflowAction
            self.overrides = overrides
            self.partitionFields = partitionFields
            self.tooManyBucketsAction = tooManyBucketsAction
            self.type = .quota
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            limit: Datadog.ObservabilityPipelineQuotaProcessorLimit,
            name: String,
            type: Datadog.ObservabilityPipelineQuotaProcessor.TypeValue,
            displayName: String?,
            dropEvents: Bool?,
            ignoreWhenMissingPartitions: Bool?,
            overflowAction: Datadog.ObservabilityPipelineQuotaProcessor.OverflowAction?,
            overrides: [Datadog.ObservabilityPipelineQuotaProcessorOverride]?,
            partitionFields: [String]?,
            tooManyBucketsAction: Datadog.ObservabilityPipelineQuotaProcessor.TooManyBucketsAction?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.limit = limit
            self.name = name
            self.type = type
            self.displayName = displayName
            self.dropEvents = dropEvents
            self.ignoreWhenMissingPartitions = ignoreWhenMissingPartitions
            self.overflowAction = overflowAction
            self.overrides = overrides
            self.partitionFields = partitionFields
            self.tooManyBucketsAction = tooManyBucketsAction
        }
    }
}

extension Datadog.ObservabilityPipelineQuotaProcessor.OverflowAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drop": .drop
            case "no_action": .noAction
            case "overflow_routing": .overflowRouting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drop: "drop"
        case .noAction: "no_action"
        case .overflowRouting: "overflow_routing"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineQuotaProcessor.TooManyBucketsAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drop": .drop
            case "no_action": .noAction
            case "overflow_routing": .overflowRouting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drop: "drop"
        case .noAction: "no_action"
        case .overflowRouting: "overflow_routing"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineQuotaProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineQuotaProcessor {
    public enum OverflowAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drop
        case noAction
        case overflowRouting
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineQuotaProcessor {
    public enum TooManyBucketsAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drop
        case noAction
        case overflowRouting
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineQuotaProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case quota
    }
}
