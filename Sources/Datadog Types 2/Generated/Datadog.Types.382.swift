public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesRuleServiceRootCause: Hashable, Sendable, JSON.Coded {
        public var service: String
        public let type: Datadog.DeploymentGatesRuleServiceRootCause.TypeValue

        public init(service: String) {
            self.service = service
            self.type = .service
        }

        private init(service: String, type: Datadog.DeploymentGatesRuleServiceRootCause.TypeValue) {
            self.service = service
            self.type = type
        }
    }
}

extension Datadog.DeploymentGatesRuleServiceRootCause.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesRuleServiceRootCause {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case service
    }
}
