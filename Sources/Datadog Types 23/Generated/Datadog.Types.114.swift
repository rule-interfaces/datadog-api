public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ListRulesResponseDataItem]?
        public var links: Datadog.ListRulesResponseLinks?

        public init(data: [Datadog.ListRulesResponseDataItem]? = nil, links: Datadog.ListRulesResponseLinks? = nil) {
            self.data = data
            self.links = links
        }
    }
}
