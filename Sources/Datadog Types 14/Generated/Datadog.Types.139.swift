public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansListRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.SpansQueryFilter?
        public var options: Datadog.SpansQueryOptions?
        public var page: Datadog.SpansListRequestPage?
        public var sort: String?

        public init(filter: Datadog.SpansQueryFilter? = nil, options: Datadog.SpansQueryOptions? = nil, page: Datadog.SpansListRequestPage? = nil, sort: String? = nil) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
