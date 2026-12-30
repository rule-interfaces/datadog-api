public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsResponseResultsVulnerableSymbols: Hashable, Sendable, JSON.Coded {
        public var advisoryId: String?
        public var symbols: [Datadog.ResolveVulnerableSymbolsResponseResultsVulnerableSymbolsSymbols]?

        public init(advisoryId: String? = nil, symbols: [Datadog.ResolveVulnerableSymbolsResponseResultsVulnerableSymbolsSymbols]? = nil) {
            self.advisoryId = advisoryId
            self.symbols = symbols
        }
    }
}
