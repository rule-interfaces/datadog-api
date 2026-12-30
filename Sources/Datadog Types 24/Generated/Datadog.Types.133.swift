public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ResolveVulnerableSymbolsResponseData?

        public init(data: Datadog.ResolveVulnerableSymbolsResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRulesetListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CustomRuleset]

        public init(data: [Datadog.CustomRuleset]) {
            self.data = data
        }
    }
}
