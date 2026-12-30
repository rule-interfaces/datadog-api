public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebIntegrationAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WebIntegrationAccountUpdateRequestAttributes
        public let type: Datadog.WebIntegrationAccountUpdateRequestData.TypeValue

        public init(attributes: Datadog.WebIntegrationAccountUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .account
        }

        private init(attributes: Datadog.WebIntegrationAccountUpdateRequestAttributes, type: Datadog.WebIntegrationAccountUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.WebIntegrationAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WebIntegrationAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account = "Account"
    }
}
