public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleFailureEvidence: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var finding: String

        public init(category: String, finding: String) {
            self.category = category
            self.finding = finding
        }
    }
}
