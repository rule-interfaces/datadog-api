public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRuleResponseDataAttributesUpdatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var handle: String?
        public var name: String?

        public init(id: String, handle: String? = nil, name: String? = nil) {
            self.id = id
            self.handle = handle
            self.name = name
        }
    }
}
