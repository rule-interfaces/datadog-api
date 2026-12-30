public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DeploymentGatesRuleRootCause: Hashable, Sendable, JSON.Coded {
        indirect case deploymentGatesRuleCodeChangeRootCause(Datadog.DeploymentGatesRuleCodeChangeRootCause)
        indirect case deploymentGatesRuleInfraRootCause(Datadog.DeploymentGatesRuleInfraRootCause)
        indirect case deploymentGatesRuleServiceRootCause(Datadog.DeploymentGatesRuleServiceRootCause)
        case other(JSON)
    }
}

extension Datadog.DeploymentGatesRuleRootCause {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("code_change") {
                    return .deploymentGatesRuleCodeChangeRootCause(try Datadog.DeploymentGatesRuleCodeChangeRootCause.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("infra") { return .deploymentGatesRuleInfraRootCause(try Datadog.DeploymentGatesRuleInfraRootCause.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("service") { return .deploymentGatesRuleServiceRootCause(try Datadog.DeploymentGatesRuleServiceRootCause.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deploymentGatesRuleCodeChangeRootCause(let value): try Datadog.DeploymentGatesRuleCodeChangeRootCause.coder.json(value)
                case .deploymentGatesRuleInfraRootCause(let value): try Datadog.DeploymentGatesRuleInfraRootCause.coder.json(value)
                case .deploymentGatesRuleServiceRootCause(let value): try Datadog.DeploymentGatesRuleServiceRootCause.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
