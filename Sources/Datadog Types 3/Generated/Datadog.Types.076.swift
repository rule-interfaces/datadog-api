public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentHoldoutV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var evaluationOrder: Int64?
        public var holdoutType: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.HoldoutType?
        public var key: String?
        public var kind: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.Kind?
        public var name: String?
        public var state: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.State?
        public var trafficAllocation: Double?
        public var usesDatadogFeatureFlags: Bool?

        public init(
            evaluationOrder: Int64? = nil,
            holdoutType: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.HoldoutType? = nil,
            key: String? = nil,
            kind: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.Kind? = nil,
            name: String? = nil,
            state: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.State? = nil,
            trafficAllocation: Double? = nil,
            usesDatadogFeatureFlags: Bool? = nil
        ) {
            self.evaluationOrder = evaluationOrder
            self.holdoutType = holdoutType
            self.key = key
            self.kind = kind
            self.name = name
            self.state = state
            self.trafficAllocation = trafficAllocation
            self.usesDatadogFeatureFlags = usesDatadogFeatureFlags
        }
    }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.HoldoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "SELECTIVE": .selective
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .selective: "SELECTIVE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGED": .managed
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "MANAGED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "INCLUDING": .including
            case "WAITING_FOR_ANALYSIS": .waitingForAnalysis
            case "ANALYSING": .analysing
            case "COMPLETE": .complete
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .including: "INCLUDING"
        case .waitingForAnalysis: "WAITING_FOR_ANALYSIS"
        case .analysing: "ANALYSING"
        case .complete: "COMPLETE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes {
    public enum HoldoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case selective
        case unknown
        case other(String)
    }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case external
        case unknown
        case other(String)
    }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case including
        case waitingForAnalysis
        case analysing
        case complete
        case unknown
        case other(String)
    }
}
