public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DORADeploymentPatchByVersionRemediation: Hashable, Sendable, JSON.Coded {
        indirect case doraDeploymentPatchByVersionRemediationById(Datadog.DORADeploymentPatchByVersionRemediationByID)
        indirect case doraDeploymentPatchByVersionRemediationByVersion(Datadog.DORADeploymentPatchByVersionRemediationByVersion)
        case other(JSON)
    }
}

extension Datadog.DORADeploymentPatchByVersionRemediation {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["id", "type"]) {
                    return .doraDeploymentPatchByVersionRemediationById(try Datadog.DORADeploymentPatchByVersionRemediationByID.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["version", "type"]) {
                    return .doraDeploymentPatchByVersionRemediationByVersion(try Datadog.DORADeploymentPatchByVersionRemediationByVersion.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .doraDeploymentPatchByVersionRemediationById(let value): try Datadog.DORADeploymentPatchByVersionRemediationByID.coder.json(value)
                case .doraDeploymentPatchByVersionRemediationByVersion(let value): try Datadog.DORADeploymentPatchByVersionRemediationByVersion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
