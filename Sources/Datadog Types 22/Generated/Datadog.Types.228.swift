public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: Datadog.TwilioIntegrationAccountSettingsResponse
        public var authentication: Datadog.TwilioIntegrationAccountBasicAuthResponse?
        public var dataflows: Datadog.TwilioIntegrationDataflowsResponse?

        public init(
            name: String,
            settings: Datadog.TwilioIntegrationAccountSettingsResponse,
            authentication: Datadog.TwilioIntegrationAccountBasicAuthResponse? = nil,
            dataflows: Datadog.TwilioIntegrationDataflowsResponse? = nil
        ) {
            self.name = name
            self.settings = settings
            self.authentication = authentication
            self.dataflows = dataflows
        }
    }
}
