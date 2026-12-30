public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        public var email: String?
        public var name: String?
        public var title: String?

        public init(disabled: Bool? = nil, email: String? = nil, name: String? = nil, title: String? = nil) {
            self.disabled = disabled
            self.email = email
            self.name = name
            self.title = title
        }
    }
}
