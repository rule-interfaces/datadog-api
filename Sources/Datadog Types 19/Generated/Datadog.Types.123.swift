public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.TwilioIntegrationAccountBasicAuthRequest
        public var name: String
        public var settings: Datadog.TwilioIntegrationAccountSettingsRequest
        public var dataflows: Datadog.TwilioIntegrationDataflowsRequest?

        public init(
            authentication: Datadog.TwilioIntegrationAccountBasicAuthRequest,
            name: String,
            settings: Datadog.TwilioIntegrationAccountSettingsRequest,
            dataflows: Datadog.TwilioIntegrationDataflowsRequest? = nil
        ) {
            self.authentication = authentication
            self.name = name
            self.settings = settings
            self.dataflows = dataflows
        }
    }
}
