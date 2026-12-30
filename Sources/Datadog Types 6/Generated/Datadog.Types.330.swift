public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsResponseResultsVulnerableSymbolsSymbols: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var value: String?

        public init(name: String? = nil, type: String? = nil, value: String? = nil) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}
