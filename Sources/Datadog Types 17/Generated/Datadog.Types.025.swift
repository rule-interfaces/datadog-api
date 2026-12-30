public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentVersionsV2Response: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FleetAgentVersionV2]
        public var meta: Datadog.FleetAgentVersionsV2ResponseMeta?

        public init(data: [Datadog.FleetAgentVersionV2], meta: Datadog.FleetAgentVersionsV2ResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
