public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReferenceAttributes: Hashable, Sendable, JSON.Coded {
        public var avatar: String?
        public var description: String?
        public var handle: String?
        public var name: String?

        public init(avatar: String? = nil, description: String? = nil, handle: String? = nil, name: String? = nil) {
            self.avatar = avatar
            self.description = description
            self.handle = handle
            self.name = name
        }
    }
}
