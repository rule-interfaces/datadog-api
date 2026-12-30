public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentPatchByVersionRemediationByVersion: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.DORADeploymentPatchByVersionRemediationByVersion.TypeValue
        public var version: String

        public init(type: Datadog.DORADeploymentPatchByVersionRemediationByVersion.TypeValue, version: String) {
            self.type = type
            self.version = version
        }
    }
}

extension Datadog.DORADeploymentPatchByVersionRemediationByVersion.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rollback": .rollback
            case "rollforward": .rollforward
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rollback: "rollback"
        case .rollforward: "rollforward"
        case .other(let value): value
        }
    }
}

extension Datadog.DORADeploymentPatchByVersionRemediationByVersion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rollback
        case rollforward
        case other(String)
    }
}
