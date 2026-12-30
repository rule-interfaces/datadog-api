public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentVersionsV2ResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FleetAgentVersionsV2Page?

        public init(page: Datadog.FleetAgentVersionsV2Page? = nil) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentsV2ResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FleetAgentsV2Page?

        public init(page: Datadog.FleetAgentsV2Page? = nil) {
            self.page = page
        }
    }
}
