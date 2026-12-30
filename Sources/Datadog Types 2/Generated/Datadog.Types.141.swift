public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var tags: String?
        public var url: String?

        public init(tags: String? = nil, url: String? = nil) {
            self.tags = tags
            self.url = url
        }
    }
}
