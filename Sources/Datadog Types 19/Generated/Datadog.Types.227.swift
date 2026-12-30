public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerTargetGroupRelationships: Hashable, Sendable, JSON.Coded {
        public var rules: Datadog.SensitiveDataScannerRuleData

        public init(rules: Datadog.SensitiveDataScannerRuleData) {
            self.rules = rules
        }
    }
}
