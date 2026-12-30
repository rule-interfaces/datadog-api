public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyActionPattern: Hashable, Sendable, JSON.Coded {
        public var actionFqns: [String]
        public var integration: Datadog.ExecutionPolicyActionPattern.Integration

        public init(actionFqns: [String], integration: Datadog.ExecutionPolicyActionPattern.Integration) {
            self.actionFqns = actionFqns
            self.integration = integration
        }
    }
}

extension Datadog.ExecutionPolicyActionPattern.Integration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INTEGRATION_KUBERNETES": .integrationKubernetes
            case "INTEGRATION_SCRIPT": .integrationScript
            case "INTEGRATION_REMOTE_ACTION": .integrationRemoteAction
            case "INTEGRATION_SLACK": .integrationSlack
            case "INTEGRATION_AWS": .integrationAws
            case "INTEGRATION_AZURE": .integrationAzure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .integrationKubernetes: "INTEGRATION_KUBERNETES"
        case .integrationScript: "INTEGRATION_SCRIPT"
        case .integrationRemoteAction: "INTEGRATION_REMOTE_ACTION"
        case .integrationSlack: "INTEGRATION_SLACK"
        case .integrationAws: "INTEGRATION_AWS"
        case .integrationAzure: "INTEGRATION_AZURE"
        case .other(let value): value
        }
    }
}

extension Datadog.ExecutionPolicyActionPattern {
    public enum Integration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integrationKubernetes
        case integrationScript
        case integrationRemoteAction
        case integrationSlack
        case integrationAws
        case integrationAzure
        case other(String)
    }
}
