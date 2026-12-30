public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTriggerResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var configId: String
        public var runId: String
        public var status: String

        public init(configId: String, runId: String, status: String) {
            self.configId = configId
            self.runId = runId
            self.status = status
        }
    }
}
