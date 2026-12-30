public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentsV2Response: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FleetAgentV2]
        public var meta: Datadog.FleetAgentsV2ResponseMeta?

        public init(data: [Datadog.FleetAgentV2], meta: Datadog.FleetAgentsV2ResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
