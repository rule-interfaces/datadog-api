public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WebIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.WebIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.WebIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .account
        }

        private init(attributes: Datadog.WebIntegrationAccountResponseAttributes, id: String, type: Datadog.WebIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.WebIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WebIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account = "Account"
    }
}
