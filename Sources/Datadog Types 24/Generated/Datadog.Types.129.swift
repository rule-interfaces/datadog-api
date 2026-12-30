public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGetConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerGetConfigResponseData?
        public var included: [Datadog.SensitiveDataScannerGetConfigIncludedItem]?
        public var meta: JSON?

        public init(data: Datadog.SensitiveDataScannerGetConfigResponseData? = nil, included: [Datadog.SensitiveDataScannerGetConfigIncludedItem]? = nil, meta: JSON? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
