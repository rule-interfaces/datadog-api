public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupRelationships: Hashable, Sendable, JSON.Coded {
        public var configuration: Datadog.SensitiveDataScannerConfigurationData?
        public var rules: Datadog.SensitiveDataScannerRuleData?

        public init(configuration: Datadog.SensitiveDataScannerConfigurationData? = nil, rules: Datadog.SensitiveDataScannerRuleData? = nil) {
            self.configuration = configuration
            self.rules = rules
        }
    }
}
