public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigsResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var configs: [Datadog.LLMObsPatternsConfigItem]

        public init(configs: [Datadog.LLMObsPatternsConfigItem]) {
            self.configs = configs
        }
    }
}
