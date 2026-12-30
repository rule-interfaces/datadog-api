public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryGrantRequestListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TemporaryGrantRequestData]
        public var meta: Datadog.TemporaryGrantRequestListMeta

        public init(data: [Datadog.TemporaryGrantRequestData], meta: Datadog.TemporaryGrantRequestListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
