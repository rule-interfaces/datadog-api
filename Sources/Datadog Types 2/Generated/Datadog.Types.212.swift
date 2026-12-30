public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentPatchByVersionRemediationByID: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.DORADeploymentPatchByVersionRemediationByID.TypeValue

        public init(id: String, type: Datadog.DORADeploymentPatchByVersionRemediationByID.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DORADeploymentPatchByVersionRemediationByID.TypeValue {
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

extension Datadog.DORADeploymentPatchByVersionRemediationByID {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rollback
        case rollforward
        case other(String)
    }
}
