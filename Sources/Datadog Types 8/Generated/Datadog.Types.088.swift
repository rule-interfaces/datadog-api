public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?

        public init(apiKey: String? = nil) {
            self.apiKey = apiKey
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var customTags: String?
        public var url: String?

        public init(customTags: String? = nil, url: String? = nil) {
            self.customTags = customTags
            self.url = url
        }
    }
}
