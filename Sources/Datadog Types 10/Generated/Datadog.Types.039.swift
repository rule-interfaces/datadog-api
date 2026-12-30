public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainAllowlist: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DomainAllowlist.TypeValue
        public var attributes: Datadog.DomainAllowlistAttributes?
        public var id: String?

        public init(attributes: Datadog.DomainAllowlistAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .domainAllowlist
        }

        private init(type: Datadog.DomainAllowlist.TypeValue, attributes: Datadog.DomainAllowlistAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DomainAllowlist.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DomainAllowlist {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainAllowlist = "domain_allowlist"
    }
}
