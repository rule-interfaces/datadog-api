public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentUser: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var id: String?
        public var name: String?

        public init(email: String? = nil, handle: String? = nil, icon: String? = nil, id: String? = nil, name: String? = nil) {
            self.email = email
            self.handle = handle
            self.icon = icon
            self.id = id
            self.name = name
        }
    }
}
