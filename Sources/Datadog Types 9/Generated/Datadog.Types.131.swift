public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamAttributes: Hashable, Sendable, JSON.Coded {
        public var provisionedBy: String?
        public var provisionedById: String?
        public var role: String?

        public init(provisionedBy: String? = nil, provisionedById: String? = nil, role: String? = nil) {
            self.provisionedBy = provisionedBy
            self.provisionedById = provisionedById
            self.role = role
        }
    }
}
