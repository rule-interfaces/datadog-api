public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestsSearchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.FlakyTestsSearchFilter?
        public var page: Datadog.FlakyTestsSearchPageOptions?
        public var sort: String?

        public init(filter: Datadog.FlakyTestsSearchFilter? = nil, page: Datadog.FlakyTestsSearchPageOptions? = nil, sort: String? = nil) {
            self.filter = filter
            self.page = page
            self.sort = sort
        }
    }
}
