public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var results: [Datadog.ResolveVulnerableSymbolsResponseResults]?

        public init(results: [Datadog.ResolveVulnerableSymbolsResponseResults]? = nil) {
            self.results = results
        }
    }
}
