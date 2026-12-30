public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleValidationResultAttributes: Hashable, Sendable, JSON.Coded {
        public var errors: [Datadog.SecurityIaCCustomRuleValidationError]
        public var findings: [Datadog.SecurityIaCCustomRuleValidationFinding]
        public var isValid: Bool

        public init(errors: [Datadog.SecurityIaCCustomRuleValidationError], findings: [Datadog.SecurityIaCCustomRuleValidationFinding], isValid: Bool) {
            self.errors = errors
            self.findings = findings
            self.isValid = isValid
        }
    }
}
