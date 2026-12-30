public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupsMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.RemediationGroupsPageMeta

        public init(page: Datadog.RemediationGroupsPageMeta) {
            self.page = page
        }
    }
}
