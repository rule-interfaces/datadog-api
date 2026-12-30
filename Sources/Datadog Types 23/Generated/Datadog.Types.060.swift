public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAllowlistData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.IPAllowlistData.TypeValue
        public var attributes: Datadog.IPAllowlistAttributes?
        public var id: String?

        public init(attributes: Datadog.IPAllowlistAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .ipAllowlist
        }

        private init(type: Datadog.IPAllowlistData.TypeValue, attributes: Datadog.IPAllowlistAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.IPAllowlistData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IPAllowlistData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipAllowlist = "ip_allowlist"
    }
}
