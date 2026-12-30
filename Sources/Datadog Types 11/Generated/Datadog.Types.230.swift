public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAllowlistEntryData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.IPAllowlistEntryData.TypeValue
        public var attributes: Datadog.IPAllowlistEntryAttributes?
        public var id: String?

        public init(attributes: Datadog.IPAllowlistEntryAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .ipAllowlistEntry
        }

        private init(type: Datadog.IPAllowlistEntryData.TypeValue, attributes: Datadog.IPAllowlistEntryAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.IPAllowlistEntryData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IPAllowlistEntryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipAllowlistEntry = "ip_allowlist_entry"
    }
}
