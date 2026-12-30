public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDashboardAttributes: Hashable, Sendable, JSON.Coded {
        public var popularity: Double?
        public var tags: [String]?
        public var title: String?
        public var url: String?

        public init(popularity: Double? = nil, tags: [String]? = nil, title: String? = nil, url: String? = nil) {
            self.popularity = popularity
            self.tags = tags
            self.title = title
            self.url = url
        }
    }
}
