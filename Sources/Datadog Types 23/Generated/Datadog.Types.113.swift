public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OutcomesResponseDataItem]?
        public var included: [Datadog.OutcomesResponseIncludedItem]?
        public var links: Datadog.OutcomesResponseLinks?
        public var meta: Datadog.PaginatedResponseMeta?

        public init(
            data: [Datadog.OutcomesResponseDataItem]? = nil,
            included: [Datadog.OutcomesResponseIncludedItem]? = nil,
            links: Datadog.OutcomesResponseLinks? = nil,
            meta: Datadog.PaginatedResponseMeta? = nil
        ) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
