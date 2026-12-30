public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CloudIntegrationAccountUpdateData.TypeValue
        public var attributes: Datadog.CloudIntegrationAccountUpdateAttributes?
        public var id: String?

        public init(attributes: Datadog.CloudIntegrationAccountUpdateAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .account
        }

        private init(type: Datadog.CloudIntegrationAccountUpdateData.TypeValue, attributes: Datadog.CloudIntegrationAccountUpdateAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CloudIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}
