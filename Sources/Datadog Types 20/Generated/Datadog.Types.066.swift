public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2WriteResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetConfigPolicyV2Write

        public init(data: Datadog.FleetConfigPolicyV2Write) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetConfigPolicyV2

        public init(data: Datadog.FleetConfigPolicyV2) {
            self.data = data
        }
    }
}
