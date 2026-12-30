public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemRumStep: Hashable, Sendable, JSON.Coded {
        public var nodes: [Datadog.DemRumNode]
        public var type: Datadog.DemRumStep.TypeValue

        public init(nodes: [Datadog.DemRumNode], type: Datadog.DemRumStep.TypeValue) {
            self.nodes = nodes
            self.type = type
        }
    }
}

extension Datadog.DemRumStep.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "start": .start
            case "stop": .stop
            case "step": .step
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "start"
        case .stop: "stop"
        case .step: "step"
        case .other(let value): value
        }
    }
}

extension Datadog.DemRumStep {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case stop
        case step
        case other(String)
    }
}
