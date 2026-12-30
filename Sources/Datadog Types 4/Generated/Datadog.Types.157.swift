public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceCode: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var id: String
        public var type: String

        public init(code: String, id: String, type: String) {
            self.code = code
            self.id = id
            self.type = type
        }
    }
}
