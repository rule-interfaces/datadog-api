public import Datadog_Types_1
public import Datadog_Types_10
public import JSON

extension Datadog {
    public enum DeploymentGatesEvaluationRule: Hashable, Sendable, JSON.Coded {
        indirect case deploymentGatesMonitorRule(Datadog.DeploymentGatesMonitorRule)
        indirect case deploymentGatesFddRule(Datadog.DeploymentGatesFDDRule)
        indirect case deploymentGatesBitsDeploymentAnalysisRule(Datadog.DeploymentGatesBitsDeploymentAnalysisRule)
        case other(JSON)
    }
}

extension Datadog.DeploymentGatesEvaluationRule {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("monitor") { return .deploymentGatesMonitorRule(try Datadog.DeploymentGatesMonitorRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("faulty_deployment_detection") { return .deploymentGatesFddRule(try Datadog.DeploymentGatesFDDRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bits_deployment_analysis") {
                    return .deploymentGatesBitsDeploymentAnalysisRule(try Datadog.DeploymentGatesBitsDeploymentAnalysisRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deploymentGatesMonitorRule(let value): try Datadog.DeploymentGatesMonitorRule.coder.json(value)
                case .deploymentGatesFddRule(let value): try Datadog.DeploymentGatesFDDRule.coder.json(value)
                case .deploymentGatesBitsDeploymentAnalysisRule(let value): try Datadog.DeploymentGatesBitsDeploymentAnalysisRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
