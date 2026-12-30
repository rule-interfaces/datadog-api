public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryWithRelationshipsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RestrictionQueryWithRelationships?
        public var included: [Datadog.RestrictionQueryRole]?

        public init(data: Datadog.RestrictionQueryWithRelationships? = nil, included: [Datadog.RestrictionQueryRole]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
