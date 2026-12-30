public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerWorkflowAutomationAction: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public let type: Datadog.TriggerWorkflowAutomationAction.TypeValue

        public init(handle: String) {
            self.handle = handle
            self.type = .workflow
        }

        private init(handle: String, type: Datadog.TriggerWorkflowAutomationAction.TypeValue) {
            self.handle = handle
            self.type = type
        }
    }
}

extension Datadog.TriggerWorkflowAutomationAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TriggerWorkflowAutomationAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflow
    }
}
