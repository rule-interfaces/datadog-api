public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyIncludedHost: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.APIKeyIncludedHostAttributes
        public var id: String
        public let type: Datadog.APIKeyIncludedHost.TypeValue

        public init(attributes: Datadog.APIKeyIncludedHostAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .hosts
        }

        private init(attributes: Datadog.APIKeyIncludedHostAttributes, id: String, type: Datadog.APIKeyIncludedHost.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.APIKeyIncludedHost.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.APIKeyIncludedHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hosts
    }
}
