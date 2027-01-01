public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceFunction: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parameters: JSON
        public var description: String?

        public init(name: String, parameters: JSON, description: String? = nil) {
            self.name = name
            self.parameters = parameters
            self.description = description
        }
    }
}
