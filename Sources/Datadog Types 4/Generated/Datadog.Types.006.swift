public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsBedrockMetadata: Hashable, Sendable, JSON.Coded {
        public var region: String?

        public init(region: String? = nil) {
            self.region = region
        }
    }
}
