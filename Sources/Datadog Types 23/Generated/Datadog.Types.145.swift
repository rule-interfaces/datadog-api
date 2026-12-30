public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerCreateGroupResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerGroupResponse?
        public var meta: JSON?

        public init(data: Datadog.SensitiveDataScannerGroupResponse? = nil, meta: JSON? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
