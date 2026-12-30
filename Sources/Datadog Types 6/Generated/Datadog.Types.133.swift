public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionPolicyBinding: Hashable, Sendable, JSON.Coded {
        public var principals: [String]
        public var relation: String

        public init(principals: [String], relation: String) {
            self.principals = principals
            self.relation = relation
        }
    }
}
