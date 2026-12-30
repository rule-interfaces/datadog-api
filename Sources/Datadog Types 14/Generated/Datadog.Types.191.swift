public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerRuleData: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SensitiveDataScannerRule]?

        public init(data: [Datadog.SensitiveDataScannerRule]? = nil) {
            self.data = data
        }
    }
}
