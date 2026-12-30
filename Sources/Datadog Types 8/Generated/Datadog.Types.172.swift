public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyConfigDataAttributesLogsConfig: Hashable, Sendable, JSON.Coded {
        public var compartmentTagFilters: [String]?
        public var enabled: Bool?
        public var enabledServices: [String]?
        public var resourceTagFilters: [String: [String]]?

        public init(compartmentTagFilters: [String]? = nil, enabled: Bool? = nil, enabledServices: [String]? = nil, resourceTagFilters: [String: [String]]? = nil) {
            self.compartmentTagFilters = compartmentTagFilters
            self.enabled = enabled
            self.enabledServices = enabledServices
            self.resourceTagFilters = resourceTagFilters
        }
    }
}
