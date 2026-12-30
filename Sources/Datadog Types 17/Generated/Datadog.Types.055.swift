public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatTargetAudienceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatTargetAudienceData

        public init(data: Datadog.GoogleChatTargetAudienceData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.JiraAccountData]
        public var meta: Datadog.JiraAccountsMeta?

        public init(data: [Datadog.JiraAccountData], meta: Datadog.JiraAccountsMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
