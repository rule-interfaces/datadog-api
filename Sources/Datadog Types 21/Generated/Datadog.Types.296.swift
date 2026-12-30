public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSpikeProtectionProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var name: String
        public var spikeAction: Datadog.ObservabilityPipelineSpikeProtectionProcessor.SpikeAction
        public let type: Datadog.ObservabilityPipelineSpikeProtectionProcessor.TypeValue
        public var actionWhenMissingPartitions: Datadog.ObservabilityPipelineSpikeProtectionProcessor.ActionWhenMissingPartitions?
        public var displayName: String?
        public var minimalThreshold: Int64?
        public var minimalThresholdOverrides: [Datadog.ObservabilityPipelineSpikeProtectionProcessorThresholdOverride]?
        public var partitionFields: [String]?
        public var spikeThreshold: Double?

        public init(
            enabled: Bool,
            id: String,
            include: String,
            name: String,
            spikeAction: Datadog.ObservabilityPipelineSpikeProtectionProcessor.SpikeAction,
            actionWhenMissingPartitions: Datadog.ObservabilityPipelineSpikeProtectionProcessor.ActionWhenMissingPartitions? = nil,
            displayName: String? = nil,
            minimalThreshold: Int64? = nil,
            minimalThresholdOverrides: [Datadog.ObservabilityPipelineSpikeProtectionProcessorThresholdOverride]? = nil,
            partitionFields: [String]? = nil,
            spikeThreshold: Double? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.name = name
            self.spikeAction = spikeAction
            self.actionWhenMissingPartitions = actionWhenMissingPartitions
            self.displayName = displayName
            self.minimalThreshold = minimalThreshold
            self.minimalThresholdOverrides = minimalThresholdOverrides
            self.partitionFields = partitionFields
            self.spikeThreshold = spikeThreshold
            self.type = .spikeProtection
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            name: String,
            spikeAction: Datadog.ObservabilityPipelineSpikeProtectionProcessor.SpikeAction,
            type: Datadog.ObservabilityPipelineSpikeProtectionProcessor.TypeValue,
            actionWhenMissingPartitions: Datadog.ObservabilityPipelineSpikeProtectionProcessor.ActionWhenMissingPartitions?,
            displayName: String?,
            minimalThreshold: Int64?,
            minimalThresholdOverrides: [Datadog.ObservabilityPipelineSpikeProtectionProcessorThresholdOverride]?,
            partitionFields: [String]?,
            spikeThreshold: Double?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.name = name
            self.spikeAction = spikeAction
            self.type = type
            self.actionWhenMissingPartitions = actionWhenMissingPartitions
            self.displayName = displayName
            self.minimalThreshold = minimalThreshold
            self.minimalThresholdOverrides = minimalThresholdOverrides
            self.partitionFields = partitionFields
            self.spikeThreshold = spikeThreshold
        }
    }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessor.ActionWhenMissingPartitions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ignore": .ignore
            case "default_bucket": .defaultBucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ignore: "ignore"
        case .defaultBucket: "default_bucket"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessor.SpikeAction {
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

extension Datadog.ObservabilityPipelineSpikeProtectionProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessor {
    public enum ActionWhenMissingPartitions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignore
        case defaultBucket
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessor {
    public enum SpikeAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drop
        case noAction
        case overflowRouting
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spikeProtection = "spike_protection"
    }
}
