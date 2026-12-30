public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct TeamHierarchyMemberAttributes: Hashable, Sendable, JSON.Coded {
        public var isDirect: Bool
        public var directRole: String?
        public var provisionedBy: String?
        public var provisionedById: String?

        public init(isDirect: Bool, directRole: String? = nil, provisionedBy: String? = nil, provisionedById: String? = nil) {
            self.isDirect = isDirect
            self.directRole = directRole
            self.provisionedBy = provisionedBy
            self.provisionedById = provisionedById
        }
    }
}
