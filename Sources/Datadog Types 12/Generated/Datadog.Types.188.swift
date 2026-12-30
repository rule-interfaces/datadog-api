public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct LLMObsPatternsClusteredPointsResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var points: [Datadog.LLMObsPatternsClusteredPoint]
        public var topicId: String
        public var nextPageToken: String?

        public init(points: [Datadog.LLMObsPatternsClusteredPoint], topicId: String, nextPageToken: String? = nil) {
            self.points = points
            self.topicId = topicId
            self.nextPageToken = nextPageToken
        }
    }
}
