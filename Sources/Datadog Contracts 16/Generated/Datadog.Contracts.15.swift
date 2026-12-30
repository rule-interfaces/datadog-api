public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgGroupPolicySuggestions: OrgGroupPolicySuggestions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.OrgGroupPolicySuggestions.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicySuggestionListResponse
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicySuggestions: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroupPolicySuggestions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_policy_suggestions"
        HTTP.Query.form(DatadogContracts16.V2.OrgGroupPolicySuggestions.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicySuggestions {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgGroupPolicySuggestions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[org_group_id]")
        public var filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.filterOrgGroupId = filterOrgGroupId
        }
    }
}
