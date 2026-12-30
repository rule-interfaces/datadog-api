public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostOrchestrator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CostOrchestrator.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .costOrchestrator
        }

        private init(id: String, type: Datadog.CostOrchestrator.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostOrchestrator.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostOrchestrator {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costOrchestrator = "cost_orchestrator"
    }
}
