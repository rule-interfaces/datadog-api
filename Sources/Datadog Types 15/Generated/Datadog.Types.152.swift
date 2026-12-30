public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UCConfigPairDataAttributes: Hashable, Sendable, JSON.Coded {
        public var configs: [Datadog.UCConfigPairDataAttributesConfigsItems]?

        public init(configs: [Datadog.UCConfigPairDataAttributesConfigsItems]? = nil) {
            self.configs = configs
        }
    }
}
