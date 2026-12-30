public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ResolveVulnerableSymbolsResponseData.TypeValue
        public var attributes: Datadog.ResolveVulnerableSymbolsResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ResolveVulnerableSymbolsResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .resolveVulnerableSymbolsResponse
        }

        private init(type: Datadog.ResolveVulnerableSymbolsResponseData.TypeValue, attributes: Datadog.ResolveVulnerableSymbolsResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ResolveVulnerableSymbolsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ResolveVulnerableSymbolsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resolveVulnerableSymbolsResponse = "resolve-vulnerable-symbols-response"
    }
}
