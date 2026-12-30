public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FindingNotificationRule]
        public var links: Datadog.FindingNotificationRuleListLinks
        public var meta: Datadog.FindingNotificationRuleListMeta

        public init(data: [Datadog.FindingNotificationRule], links: Datadog.FindingNotificationRuleListLinks, meta: Datadog.FindingNotificationRuleListMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
