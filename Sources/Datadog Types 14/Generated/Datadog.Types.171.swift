public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringEntraIdAzureAppRegistrationsAttributes: Hashable, Sendable, JSON.Coded {
        public var azureAppRegistrations: [Datadog.SecurityMonitoringAzureAppRegistration]
        public var hasValidPrerequisite: Bool
        public var integrationId: String?
        public var isEnabled: Bool?
        public var subscribedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            azureAppRegistrations: [Datadog.SecurityMonitoringAzureAppRegistration],
            hasValidPrerequisite: Bool,
            integrationId: String? = nil,
            isEnabled: Bool? = nil,
            subscribedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.azureAppRegistrations = azureAppRegistrations
            self.hasValidPrerequisite = hasValidPrerequisite
            self.integrationId = integrationId
            self.isEnabled = isEnabled
            self.subscribedAt = subscribedAt
        }
    }
}
