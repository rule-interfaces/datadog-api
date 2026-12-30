public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentsV2ResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FleetDeploymentsV2Page?

        public init(page: Datadog.FleetDeploymentsV2Page? = nil) {
            self.page = page
        }
    }
}
