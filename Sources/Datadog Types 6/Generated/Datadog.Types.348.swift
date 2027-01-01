public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCreator: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: Int64?
        public var name: String?

        public init(email: String? = nil, id: Int64? = nil, name: String? = nil) {
            self.email = email
            self.id = id
            self.name = name
        }
    }
}
