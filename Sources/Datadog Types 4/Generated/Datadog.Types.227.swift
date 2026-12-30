public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigBedrockOptions: Hashable, Sendable, JSON.Coded {
        public var inferenceProfile: String?
        public var region: String?

        public init(inferenceProfile: String? = nil, region: String? = nil) {
            self.inferenceProfile = inferenceProfile
            self.region = region
        }
    }
}
