public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var customerImpacted: Bool
        public var title: String
        public var customerImpactScope: String?
        public var fields: [String: Datadog.IncidentFieldAttributes]?
        public var incidentTypeUuid: String?
        public var initialCells: [Datadog.IncidentTimelineCellMarkdownCreateAttributes]?
        public var isTest: Bool?
        public var notificationHandles: [Datadog.IncidentNotificationHandle]?

        public init(
            customerImpacted: Bool,
            title: String,
            customerImpactScope: String? = nil,
            fields: [String: Datadog.IncidentFieldAttributes]? = nil,
            incidentTypeUuid: String? = nil,
            initialCells: [Datadog.IncidentTimelineCellMarkdownCreateAttributes]? = nil,
            isTest: Bool? = nil,
            notificationHandles: [Datadog.IncidentNotificationHandle]? = nil
        ) {
            self.customerImpacted = customerImpacted
            self.title = title
            self.customerImpactScope = customerImpactScope
            self.fields = fields
            self.incidentTypeUuid = incidentTypeUuid
            self.initialCells = initialCells
            self.isTest = isTest
            self.notificationHandles = notificationHandles
        }
    }
}
