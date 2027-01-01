public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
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
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipRulesResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/teams-ownership/rules"
        HTTP.Query.form(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules.Request {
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
