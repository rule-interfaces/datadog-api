public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeploymentGateParamsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateDeploymentGateParamsDataAttributes
        public let type: Datadog.CreateDeploymentGateParamsData.TypeValue

        public init(attributes: Datadog.CreateDeploymentGateParamsDataAttributes) {
            self.attributes = attributes
            self.type = .deploymentGate
        }

        private init(attributes: Datadog.CreateDeploymentGateParamsDataAttributes, type: Datadog.CreateDeploymentGateParamsData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateDeploymentGateParamsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateDeploymentGateParamsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentGate = "deployment_gate"
    }
}
