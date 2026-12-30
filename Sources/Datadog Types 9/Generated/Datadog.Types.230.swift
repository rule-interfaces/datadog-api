public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRunAsInitiator: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.WorkflowRunAsInitiator.TypeValue

        public init() {
            self.type = .initiator
        }

        private init(type: Datadog.WorkflowRunAsInitiator.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.WorkflowRunAsInitiator.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WorkflowRunAsInitiator {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case initiator
    }
}
