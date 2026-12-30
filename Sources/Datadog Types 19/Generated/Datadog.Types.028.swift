public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryRolesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RestrictionQueryRole]?

        public init(data: [Datadog.RestrictionQueryRole]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryWithoutRelationshipsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RestrictionQueryWithoutRelationships?

        public init(data: Datadog.RestrictionQueryWithoutRelationships? = nil) {
            self.data = data
        }
    }
}
