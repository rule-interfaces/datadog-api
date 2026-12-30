public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum WorkflowRunAs: Hashable, Sendable, JSON.Coded {
        indirect case workflowRunAsOwner(Datadog.WorkflowRunAsOwner)
        indirect case workflowRunAsServiceAccount(Datadog.WorkflowRunAsServiceAccount)
        indirect case workflowRunAsInitiator(Datadog.WorkflowRunAsInitiator)
        case other(JSON)
    }
}

extension Datadog.WorkflowRunAs {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("service_account") { return .workflowRunAsServiceAccount(try Datadog.WorkflowRunAsServiceAccount.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("owner") { return .workflowRunAsOwner(try Datadog.WorkflowRunAsOwner.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("initiator") { return .workflowRunAsInitiator(try Datadog.WorkflowRunAsInitiator.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowRunAsOwner(let value): try Datadog.WorkflowRunAsOwner.coder.json(value)
                case .workflowRunAsServiceAccount(let value): try Datadog.WorkflowRunAsServiceAccount.coder.json(value)
                case .workflowRunAsInitiator(let value): try Datadog.WorkflowRunAsInitiator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
