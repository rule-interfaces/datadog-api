import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemUser: Hashable, Sendable, JSON.Coded {
        @Named("UUID")
        public var uuid: String
        public var email: String
        public var handle: String
        public var name: String

        public init(uuid: String, email: String, handle: String, name: String) {
            self.uuid = uuid
            self.email = email
            self.handle = handle
            self.name = name
        }
    }
}
