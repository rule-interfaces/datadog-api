import Coder_Macros
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConfigurationRegoRule: Hashable, Sendable, JSON.Coded {
        public var policy: String
        @Named("resourceTypes")
        public var resourceTypes: [String]

        public init(policy: String, resourceTypes: [String]) {
            self.policy = policy
            self.resourceTypes = resourceTypes
        }
    }
}
