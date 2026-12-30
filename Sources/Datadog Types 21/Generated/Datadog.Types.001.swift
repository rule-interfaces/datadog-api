public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemApiPayloadArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ItemApiPayloadData]
        public var meta: Datadog.ItemApiPayloadMeta?

        public init(data: [Datadog.ItemApiPayloadData], meta: Datadog.ItemApiPayloadMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageAnnotationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PageAnnotationsData

        public init(data: Datadog.PageAnnotationsData) {
            self.data = data
        }
    }
}
