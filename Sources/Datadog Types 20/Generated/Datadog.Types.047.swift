public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricCollectionV2DTOArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ExperimentsMetricCollectionV2DTOData]
        public var links: Datadog.ExperimentsOffsetLinks?
        public var meta: Datadog.ExperimentsOffsetMeta?

        public init(data: [Datadog.ExperimentsMetricCollectionV2DTOData], links: Datadog.ExperimentsOffsetLinks? = nil, meta: Datadog.ExperimentsOffsetMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
