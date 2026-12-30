public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinksListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMOperationStrongLinkResponseData]
        public var meta: Datadog.RUMOperationStrongLinksListResponseMeta?

        public init(data: [Datadog.RUMOperationStrongLinkResponseData], meta: Datadog.RUMOperationStrongLinksListResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
