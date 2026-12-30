public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappings: Mappings.Interface, Sendable {
        public protocol Interface {
            var operations: DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Operations { get }
            func list(_ query: DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingsResponse
            func create(_ request: DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Request.Create) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/teams-ownership/mappings"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Request.ListQuery.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/config/teams-ownership/mappings"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/teams-ownership/mappings"
        \.id
    }
}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/config/teams-ownership/mappings"
        \.id
    }
}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[view_name]")
        public var filterViewName: [String]?
        @Named("filter[team_handle]")
        public var filterTeamHandle: [String]?
        @Named("filter[application_id]")
        public var filterApplicationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("filter[service]")
        public var filterService: [String]?

        public init(filterViewName: [String]? = nil, filterTeamHandle: [String]? = nil, filterApplicationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, filterService: [String]? = nil) {
            self.filterViewName = filterViewName
            self.filterTeamHandle = filterTeamHandle
            self.filterApplicationId = filterApplicationId
            self.filterService = filterService
        }
    }
}

extension DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamsOwnershipMappingCreateData

        public init(data: Datadog.TeamsOwnershipMappingCreateData) {
            self.data = data
        }
    }
}
