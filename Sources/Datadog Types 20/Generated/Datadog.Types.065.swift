public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPoliciesV2Response: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FleetConfigPolicyV2]
        public var meta: Datadog.FleetConfigPoliciesV2ResponseMeta

        public init(data: [Datadog.FleetConfigPolicyV2], meta: Datadog.FleetConfigPoliciesV2ResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
