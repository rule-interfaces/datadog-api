public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesRuleInfraRootCause: Hashable, Sendable, JSON.Coded {
        public var resource: String
        public let type: Datadog.DeploymentGatesRuleInfraRootCause.TypeValue

        public init(resource: String) {
            self.resource = resource
            self.type = .infra
        }

        private init(resource: String, type: Datadog.DeploymentGatesRuleInfraRootCause.TypeValue) {
            self.resource = resource
            self.type = type
        }
    }
}

extension Datadog.DeploymentGatesRuleInfraRootCause.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesRuleInfraRootCause {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case infra
    }
}
