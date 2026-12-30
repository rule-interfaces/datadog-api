public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPoliciesV2ResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FleetConfigPoliciesV2Page

        public init(page: Datadog.FleetConfigPoliciesV2Page) {
            self.page = page
        }
    }
}
