public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var tags: String?

        public init(url: String, tags: String? = nil) {
            self.url = url
            self.tags = tags
        }
    }
}
