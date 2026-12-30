public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TwilioIntegrationAccountCreateAttributes
        public let type: Datadog.TwilioIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.TwilioIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.TwilioIntegrationAccountCreateAttributes, type: Datadog.TwilioIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TwilioIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TwilioIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
