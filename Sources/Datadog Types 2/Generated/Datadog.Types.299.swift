import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseIncludedRelatedOncallEscalationItem: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("escalationLevel")
        public var escalationLevel: Int64?
        public var name: String?

        public init(email: String? = nil, escalationLevel: Int64? = nil, name: String? = nil) {
            self.email = email
            self.escalationLevel = escalationLevel
            self.name = name
        }
    }
}
