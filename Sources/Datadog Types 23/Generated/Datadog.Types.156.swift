public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.StatusPageData]
        public var included: [Datadog.StatusPagesUser]?
        public var meta: Datadog.PaginationMeta?

        public init(data: [Datadog.StatusPageData], included: [Datadog.StatusPagesUser]? = nil, meta: Datadog.PaginationMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
