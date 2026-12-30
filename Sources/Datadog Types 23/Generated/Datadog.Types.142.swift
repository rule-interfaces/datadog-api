public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SignalGroupingStrategyData]
        public var links: Datadog.SignalGroupingStrategyListLinks
        public var meta: Datadog.SignalGroupingStrategyListMeta

        public init(data: [Datadog.SignalGroupingStrategyData], links: Datadog.SignalGroupingStrategyListLinks, meta: Datadog.SignalGroupingStrategyListMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
