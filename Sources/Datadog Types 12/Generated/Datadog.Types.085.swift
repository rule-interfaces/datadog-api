public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IntegrationAttributes
        public var id: String
        public let type: Datadog.Integration.TypeValue
        public var links: Datadog.IntegrationLinks?

        public init(attributes: Datadog.IntegrationAttributes, id: String, links: Datadog.IntegrationLinks? = nil) {
            self.attributes = attributes
            self.id = id
            self.links = links
            self.type = .integration
        }

        private init(attributes: Datadog.IntegrationAttributes, id: String, type: Datadog.Integration.TypeValue, links: Datadog.IntegrationLinks?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.links = links
        }
    }
}

extension Datadog.Integration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}
