public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseIncludedUserAttributes: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var email: String?
        public var handle: String?
        public var name: String?

        public init(active: Bool? = nil, email: String? = nil, handle: String? = nil, name: String? = nil) {
            self.active = active
            self.email = email
            self.handle = handle
            self.name = name
        }
    }
}
