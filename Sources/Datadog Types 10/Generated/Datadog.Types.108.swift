public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainAllowlistResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DomainAllowlistResponseData.TypeValue
        public var attributes: Datadog.DomainAllowlistResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.DomainAllowlistResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .domainAllowlist
        }

        private init(type: Datadog.DomainAllowlistResponseData.TypeValue, attributes: Datadog.DomainAllowlistResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DomainAllowlistResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DomainAllowlistResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainAllowlist = "domain_allowlist"
    }
}
