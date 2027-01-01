public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var global: DatadogContracts5.V2.Incidents.Config.Global { get }
            var googleChatConfigurations: DatadogContracts5.V2.Incidents.Config.GoogleChatConfigurations { get }
            var googleMeetConfigurations: DatadogContracts5.V2.Incidents.Config.GoogleMeetConfigurations { get }
            var impactFields: DatadogContracts5.V2.Incidents.Config.ImpactFields { get }
            var notificationRules: DatadogContracts5.V2.Incidents.Config.NotificationRules { get }
            var notificationTemplates: DatadogContracts5.V2.Incidents.Config.NotificationTemplates { get }
            var postmortemTemplates: DatadogContracts5.V2.Incidents.Config.PostmortemTemplates { get }
            var rules: DatadogContracts5.V2.Incidents.Config.Rules { get }
            var statuses: DatadogContracts5.V2.Incidents.Config.Statuses { get }
            var transitionForms: DatadogContracts5.V2.Incidents.Config.TransitionForms { get }
            var types: DatadogContracts5.V2.Incidents.Config.Types { get }
            var userDefinedFields: DatadogContracts5.V2.Incidents.Config.UserDefinedFields { get }
            var userDefinedRoles: DatadogContracts5.V2.Incidents.Config.UserDefinedRoles { get }
        }
    }
}

extension DatadogContracts5.V2.Incidents.Config: HTTP.Interface {}
