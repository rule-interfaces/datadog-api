public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesUserAttributes: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var name: String?
        public var uuid: String?

        public init(email: String? = nil, handle: String? = nil, icon: String? = nil, name: String? = nil, uuid: String? = nil) {
            self.email = email
            self.handle = handle
            self.icon = icon
            self.name = name
            self.uuid = uuid
        }
    }
}
