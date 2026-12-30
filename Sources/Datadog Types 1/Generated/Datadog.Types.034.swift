public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseLinkAttributes: Hashable, Sendable, JSON.Coded {
        public var childEntityId: String
        public var childEntityType: String
        public var parentEntityId: String
        public var parentEntityType: String
        public var relationship: String

        public init(childEntityId: String, childEntityType: String, parentEntityId: String, parentEntityType: String, relationship: String) {
            self.childEntityId = childEntityId
            self.childEntityType = childEntityType
            self.parentEntityId = parentEntityId
            self.parentEntityType = parentEntityType
            self.relationship = relationship
        }
    }
}
