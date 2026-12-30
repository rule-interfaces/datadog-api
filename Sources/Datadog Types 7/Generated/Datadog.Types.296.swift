import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionMetaWarnings: Hashable, Sendable, JSON.Coded {
        @Named("instance-location")
        public var instanceLocation: String?
        @Named("keyword-location")
        public var keywordLocation: String?
        public var message: String?

        public init(instanceLocation: String? = nil, keywordLocation: String? = nil, message: String? = nil) {
            self.instanceLocation = instanceLocation
            self.keywordLocation = keywordLocation
            self.message = message
        }
    }
}
