public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTenancyConfigDataAttributesMetricsConfig: Hashable, Sendable, JSON.Coded {
        public var compartmentTagFilters: [String]?
        public var enabled: Bool?
        public var excludedServices: [String]?

        public init(compartmentTagFilters: [String]? = nil, enabled: Bool? = nil, excludedServices: [String]? = nil) {
            self.compartmentTagFilters = compartmentTagFilters
            self.enabled = enabled
            self.excludedServices = excludedServices
        }
    }
}
