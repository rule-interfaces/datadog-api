public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerTargetGroupListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SensitiveDataScannerTargetGroupData]
        public var meta: JSON
        public var included: [Datadog.SensitiveDataScannerTargetRuleIncludedItem]?

        public init(data: [Datadog.SensitiveDataScannerTargetGroupData], meta: JSON, included: [Datadog.SensitiveDataScannerTargetRuleIncludedItem]? = nil) {
            self.data = data
            self.meta = meta
            self.included = included
        }
    }
}
