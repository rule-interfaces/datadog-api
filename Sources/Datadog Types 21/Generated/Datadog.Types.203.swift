public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_4
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        public var autoCloseInactiveCases: Datadog.AutoCloseInactiveCases?
        public var autoTransitionAssignedCases: Datadog.AutoTransitionAssignedCases?
        public var integrationIncident: Datadog.IntegrationIncident?
        public var integrationJira: Datadog.IntegrationJira?
        public var integrationMonitor: Datadog.IntegrationMonitor?
        public var integrationOnCall: Datadog.IntegrationOnCall?
        public var integrationServiceNow: Datadog.IntegrationServiceNow?
        public var notification: Datadog.ProjectNotificationSettings?

        public init(
            autoCloseInactiveCases: Datadog.AutoCloseInactiveCases? = nil,
            autoTransitionAssignedCases: Datadog.AutoTransitionAssignedCases? = nil,
            integrationIncident: Datadog.IntegrationIncident? = nil,
            integrationJira: Datadog.IntegrationJira? = nil,
            integrationMonitor: Datadog.IntegrationMonitor? = nil,
            integrationOnCall: Datadog.IntegrationOnCall? = nil,
            integrationServiceNow: Datadog.IntegrationServiceNow? = nil,
            notification: Datadog.ProjectNotificationSettings? = nil
        ) {
            self.autoCloseInactiveCases = autoCloseInactiveCases
            self.autoTransitionAssignedCases = autoTransitionAssignedCases
            self.integrationIncident = integrationIncident
            self.integrationJira = integrationJira
            self.integrationMonitor = integrationMonitor
            self.integrationOnCall = integrationOnCall
            self.integrationServiceNow = integrationServiceNow
            self.notification = notification
        }
    }
}
