public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopeUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var features: Datadog.FleetAccessScopeFeatures?
        public var query: String?

        public init(description: String? = nil, features: Datadog.FleetAccessScopeFeatures? = nil, query: String? = nil) {
            self.description = description
            self.features = features
            self.query = query
        }
    }
}
