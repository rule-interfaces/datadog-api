public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var customTags: String
        public var url: String

        public init(customTags: String, url: String) {
            self.customTags = customTags
            self.url = url
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var customTags: String?
        public var url: String?

        public init(customTags: String? = nil, url: String? = nil) {
            self.customTags = customTags
            self.url = url
        }
    }
}
