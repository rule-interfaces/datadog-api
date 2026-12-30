public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DeploymentRulesOptions: Hashable, Sendable, JSON.Coded {
        indirect case deploymentRuleOptionsFaultyDeploymentDetection(Datadog.DeploymentRuleOptionsFaultyDeploymentDetection)
        indirect case deploymentRuleOptionsMonitor(Datadog.DeploymentRuleOptionsMonitor)
        indirect case deploymentRuleOptionsMonitorIds(Datadog.DeploymentRuleOptionsMonitorIds)
        case other(JSON)
    }
}

extension Datadog.DeploymentRulesOptions {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["query"]) { return .deploymentRuleOptionsMonitor(try Datadog.DeploymentRuleOptionsMonitor.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["monitor_ids"]) { return .deploymentRuleOptionsMonitorIds(try Datadog.DeploymentRuleOptionsMonitorIds.coder.parse(json: json)) }
                if json.isObject { return .deploymentRuleOptionsFaultyDeploymentDetection(try Datadog.DeploymentRuleOptionsFaultyDeploymentDetection.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deploymentRuleOptionsFaultyDeploymentDetection(let value): try Datadog.DeploymentRuleOptionsFaultyDeploymentDetection.coder.json(value)
                case .deploymentRuleOptionsMonitor(let value): try Datadog.DeploymentRuleOptionsMonitor.coder.json(value)
                case .deploymentRuleOptionsMonitorIds(let value): try Datadog.DeploymentRuleOptionsMonitorIds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
