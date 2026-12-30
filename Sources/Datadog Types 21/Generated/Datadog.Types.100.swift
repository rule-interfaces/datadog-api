public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRulePreviewResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NotificationRulePreviewResponseData

        public init(data: Datadog.NotificationRulePreviewResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecentlyUpdatedEntitiesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EntityContextEntity]

        public init(data: [Datadog.EntityContextEntity]) {
            self.data = data
        }
    }
}
