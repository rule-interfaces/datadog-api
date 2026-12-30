public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRunAsOwner: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.WorkflowRunAsOwner.TypeValue

        public init() {
            self.type = .owner
        }

        private init(type: Datadog.WorkflowRunAsOwner.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.WorkflowRunAsOwner.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WorkflowRunAsOwner {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case owner
    }
}
