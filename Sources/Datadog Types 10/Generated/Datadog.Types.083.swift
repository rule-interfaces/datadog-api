public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.CloudIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.CloudIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .account
        }

        private init(attributes: Datadog.CloudIntegrationAccountResponseAttributes, id: String, type: Datadog.CloudIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CloudIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}
