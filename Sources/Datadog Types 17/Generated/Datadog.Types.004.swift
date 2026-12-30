public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpScanOptions: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GcpScanOptionsData?

        public init(data: Datadog.GcpScanOptionsData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAPIsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ListAPIsResponseData]?
        public var meta: Datadog.ListAPIsResponseMeta?

        public init(data: [Datadog.ListAPIsResponseData]? = nil, meta: Datadog.ListAPIsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
