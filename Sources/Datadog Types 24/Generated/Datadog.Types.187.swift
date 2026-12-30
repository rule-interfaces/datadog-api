public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TwilioIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.TwilioIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.TwilioIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.TwilioIntegrationAccountResponseAttributes, id: String, type: Datadog.TwilioIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TwilioIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TwilioIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
