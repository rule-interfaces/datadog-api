public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsResponseResults: Hashable, Sendable, JSON.Coded {
        public var purl: String?
        public var vulnerableSymbols: [Datadog.ResolveVulnerableSymbolsResponseResultsVulnerableSymbols]?

        public init(purl: String? = nil, vulnerableSymbols: [Datadog.ResolveVulnerableSymbolsResponseResultsVulnerableSymbols]? = nil) {
            self.purl = purl
            self.vulnerableSymbols = vulnerableSymbols
        }
    }
}
