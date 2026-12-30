public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerCreateRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerRuleResponse?
        public var meta: JSON?

        public init(data: Datadog.SensitiveDataScannerRuleResponse? = nil, meta: JSON? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
