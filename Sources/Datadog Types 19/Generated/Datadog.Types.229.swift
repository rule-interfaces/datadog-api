public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerTargetRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var group: Datadog.SensitiveDataScannerGroupData?
        public var standardRule: Datadog.SensitiveDataScannerStandardRule?

        public init(group: Datadog.SensitiveDataScannerGroupData? = nil, standardRule: Datadog.SensitiveDataScannerStandardRule? = nil) {
            self.group = group
            self.standardRule = standardRule
        }
    }
}
