public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_16
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditPolicyHistoryV2DTOArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ExperimentsBanditPolicyHistoryV2DTOData]
        public var links: Datadog.ExperimentsOffsetLinks
        public var meta: Datadog.ExperimentsOffsetMeta

        public init(data: [Datadog.ExperimentsBanditPolicyHistoryV2DTOData], links: Datadog.ExperimentsOffsetLinks, meta: Datadog.ExperimentsOffsetMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
