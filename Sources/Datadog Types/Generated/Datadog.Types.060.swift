public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_24
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMOperationResponseData]
        public var links: Datadog.RUMOperationsListResponseLinks?
        public var meta: Datadog.RUMOperationsListResponseMeta?

        public init(data: [Datadog.RUMOperationResponseData], links: Datadog.RUMOperationsListResponseLinks? = nil, meta: Datadog.RUMOperationsListResponseMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
