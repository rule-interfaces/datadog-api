public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebIntegrationAccountCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WebIntegrationAccountCreateRequestAttributes
        public let type: Datadog.WebIntegrationAccountCreateRequestData.TypeValue

        public init(attributes: Datadog.WebIntegrationAccountCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .account
        }

        private init(attributes: Datadog.WebIntegrationAccountCreateRequestAttributes, type: Datadog.WebIntegrationAccountCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.WebIntegrationAccountCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WebIntegrationAccountCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account = "Account"
    }
}
