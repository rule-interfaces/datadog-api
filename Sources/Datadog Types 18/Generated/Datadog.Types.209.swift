public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationJourneyStep: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.RUMOperationJourneyStep.TypeValue
        public var composite: Datadog.RUMOperationJourneyCompositeRule?
        public var nodes: [Datadog.RUMOperationJourneyNode]?

        public init(type: Datadog.RUMOperationJourneyStep.TypeValue, composite: Datadog.RUMOperationJourneyCompositeRule? = nil, nodes: [Datadog.RUMOperationJourneyNode]? = nil) {
            self.type = type
            self.composite = composite
            self.nodes = nodes
        }
    }
}

extension Datadog.RUMOperationJourneyStep.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "start": .start
            case "update": .update
            case "stop": .stop
            case "error": .error
            case "abandoned": .abandoned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "start"
        case .update: "update"
        case .stop: "stop"
        case .error: "error"
        case .abandoned: "abandoned"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMOperationJourneyStep {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case update
        case stop
        case error
        case abandoned
        case other(String)
    }
}
