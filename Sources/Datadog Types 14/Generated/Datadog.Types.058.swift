public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveVulnerableSymbolsRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ResolveVulnerableSymbolsRequestData.TypeValue
        public var attributes: Datadog.ResolveVulnerableSymbolsRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ResolveVulnerableSymbolsRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .resolveVulnerableSymbolsRequest
        }

        private init(type: Datadog.ResolveVulnerableSymbolsRequestData.TypeValue, attributes: Datadog.ResolveVulnerableSymbolsRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ResolveVulnerableSymbolsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ResolveVulnerableSymbolsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resolveVulnerableSymbolsRequest = "resolve-vulnerable-symbols-request"
    }
}
