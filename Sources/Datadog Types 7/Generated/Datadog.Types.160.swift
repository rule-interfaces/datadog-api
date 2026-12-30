public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot2Contact: Hashable, Sendable, JSON.Coded {
        public var contact: String
        public var type: String
        public var name: String?

        public init(contact: String, type: String, name: String? = nil) {
            self.contact = contact
            self.type = type
            self.name = name
        }
    }
}
