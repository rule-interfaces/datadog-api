public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigPairAttributes: Hashable, Sendable, JSON.Coded {
        public var configs: [Datadog.AzureUCConfig]
        public var id: String?

        public init(configs: [Datadog.AzureUCConfig], id: String? = nil) {
            self.configs = configs
            self.id = id
        }
    }
}
