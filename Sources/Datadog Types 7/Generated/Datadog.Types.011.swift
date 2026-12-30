public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var data: JSON?
        public var meta: JSON?

        public init(data: JSON? = nil, meta: JSON? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var data: JSON?
        public var meta: JSON?

        public init(data: JSON? = nil, meta: JSON? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
