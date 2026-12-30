public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRunAsServiceAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.WorkflowRunAsServiceAccount.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .serviceAccount
        }

        private init(id: String, type: Datadog.WorkflowRunAsServiceAccount.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.WorkflowRunAsServiceAccount.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WorkflowRunAsServiceAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccount = "service_account"
    }
}
