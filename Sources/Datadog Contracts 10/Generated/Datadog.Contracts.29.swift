import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Incidents.Config.Types {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgSettings: OrgSettings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentOrgSettingsListResponse
            func get(incidentTypeId: String, _ query: DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.IncidentOrgSettingsResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.OrgSettings: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/types/org-settings"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/types"
        \.incidentTypeId
        "org-settings"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.OrgSettings {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("include-deleted")
        public var includeDeleted: Bool?
        public var include: String?

        public init(pageSize: Int64? = nil, pageOffset: Int64? = nil, includeDeleted: Bool? = nil, include: String? = nil) {
            self.pageSize = pageSize
            self.pageOffset = pageOffset
            self.includeDeleted = includeDeleted
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Types.OrgSettings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}
