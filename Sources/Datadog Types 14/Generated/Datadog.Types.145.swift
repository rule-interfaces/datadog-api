public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardInvitesDataObject: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SharedDashboardInvitesDataObjectAttributes
        public let type: Datadog.SharedDashboardInvitesDataObject.TypeValue

        public init(attributes: Datadog.SharedDashboardInvitesDataObjectAttributes) {
            self.attributes = attributes
            self.type = .publicDashboardInvitation
        }

        private init(attributes: Datadog.SharedDashboardInvitesDataObjectAttributes, type: Datadog.SharedDashboardInvitesDataObject.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SharedDashboardInvitesDataObject.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SharedDashboardInvitesDataObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicDashboardInvitation = "public_dashboard_invitation"
    }
}
