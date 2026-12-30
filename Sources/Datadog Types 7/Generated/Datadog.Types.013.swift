public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerReorderGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var meta: JSON?

        public init(meta: JSON? = nil) {
            self.meta = meta
        }
    }
}
