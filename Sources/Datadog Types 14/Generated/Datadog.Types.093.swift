public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFindingsSearchRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        public var page: Datadog.SecurityFindingsSearchRequestPage?
        public var sort: String?

        public init(filter: String? = nil, page: Datadog.SecurityFindingsSearchRequestPage? = nil, sort: String? = nil) {
            self.filter = filter
            self.page = page
            self.sort = sort
        }
    }
}
