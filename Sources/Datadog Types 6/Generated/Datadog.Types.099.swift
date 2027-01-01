public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsPageMetaPage: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        public var nextPageToken: String?
        public var pageSize: Int32?
        public var pageToken: String?

        public init(filter: String? = nil, nextPageToken: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) {
            self.filter = filter
            self.nextPageToken = nextPageToken
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
