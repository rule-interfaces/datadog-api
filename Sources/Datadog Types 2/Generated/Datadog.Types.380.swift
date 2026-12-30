public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesRuleCodeChangeRootCause: Hashable, Sendable, JSON.Coded {
        public var commitSha: String
        public let type: Datadog.DeploymentGatesRuleCodeChangeRootCause.TypeValue

        public init(commitSha: String) {
            self.commitSha = commitSha
            self.type = .codeChange
        }

        private init(commitSha: String, type: Datadog.DeploymentGatesRuleCodeChangeRootCause.TypeValue) {
            self.commitSha = commitSha
            self.type = type
        }
    }
}

extension Datadog.DeploymentGatesRuleCodeChangeRootCause.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesRuleCodeChangeRootCause {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeChange = "code_change"
    }
}
