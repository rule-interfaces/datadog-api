public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var restrictionQuery: String

        public init(restrictionQuery: String) {
            self.restrictionQuery = restrictionQuery
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var restrictionQuery: String

        public init(restrictionQuery: String) {
            self.restrictionQuery = restrictionQuery
        }
    }
}
