public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var authentication: Datadog.TwilioIntegrationAccountBasicAuthUpdate?
        public var dataflows: Datadog.TwilioIntegrationDataflowsRequest?
        public var name: String?
        public var settings: Datadog.TwilioIntegrationAccountSettingsUpdate?

        public init(
            authentication: Datadog.TwilioIntegrationAccountBasicAuthUpdate? = nil,
            dataflows: Datadog.TwilioIntegrationDataflowsRequest? = nil,
            name: String? = nil,
            settings: Datadog.TwilioIntegrationAccountSettingsUpdate? = nil
        ) {
            self.authentication = authentication
            self.dataflows = dataflows
            self.name = name
            self.settings = settings
        }
    }
}
