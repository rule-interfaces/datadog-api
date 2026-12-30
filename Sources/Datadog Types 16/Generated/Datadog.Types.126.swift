public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeploymentGateResponseDataAttributes
        public var id: String
        public let type: Datadog.DeploymentGateResponseData.TypeValue

        public init(attributes: Datadog.DeploymentGateResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deploymentGate
        }

        private init(attributes: Datadog.DeploymentGateResponseDataAttributes, id: String, type: Datadog.DeploymentGateResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DeploymentGateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentGate = "deployment_gate"
    }
}
