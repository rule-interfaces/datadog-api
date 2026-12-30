public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentConfigurationDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var incidentId: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var executeIntegrations: Bool?
        public var executeNotificationRules: Bool?
        public var includeInAnalytics: Bool?
        public var includeInSearch: Bool?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            incidentId: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            executeIntegrations: Bool? = nil,
            executeNotificationRules: Bool? = nil,
            includeInAnalytics: Bool? = nil,
            includeInSearch: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.incidentId = incidentId
            self.modifiedAt = modifiedAt
            self.executeIntegrations = executeIntegrations
            self.executeNotificationRules = executeNotificationRules
            self.includeInAnalytics = includeInAnalytics
            self.includeInSearch = includeInSearch
        }
    }
}
