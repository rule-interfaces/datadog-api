public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var group: Datadog.SensitiveDataScannerGroupData?
        public var standardPattern: Datadog.SensitiveDataScannerStandardPatternData?

        public init(group: Datadog.SensitiveDataScannerGroupData? = nil, standardPattern: Datadog.SensitiveDataScannerStandardPatternData? = nil) {
            self.group = group
            self.standardPattern = standardPattern
        }
    }
}
