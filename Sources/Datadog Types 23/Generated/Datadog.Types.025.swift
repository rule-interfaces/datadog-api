public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FeatureFlag

        public init(data: Datadog.FeatureFlag) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentDetailV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetAgentDetailV2

        @inline(never)
        public init(data: Datadog.FleetAgentDetailV2) {
            self.data = data
        }
    }
}
