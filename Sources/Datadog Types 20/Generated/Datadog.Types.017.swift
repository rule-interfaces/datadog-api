public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AzureUCConfigPair]

        public init(data: [Datadog.AzureUCConfigPair]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigPairsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureUCConfigPair?

        public init(data: Datadog.AzureUCConfigPair? = nil) {
            self.data = data
        }
    }
}
