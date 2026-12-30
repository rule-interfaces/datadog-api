public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_21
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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgGroupPolicies: OrgGroupPolicies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyListResponse
            func create(_ request: DatadogContracts16.V2.OrgGroupPolicies.Request.Create) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyResponse
            func get(orgGroupPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyResponse
            func update(
                orgGroupPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts16.V2.OrgGroupPolicies.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyResponse
            func delete(orgGroupPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroupPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_policies"
        HTTP.Query.form(DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/org_group_policies"
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupPolicies.Request.Create.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org_group_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupPolicies.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_group_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgGroupPolicies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[org_group_id]")
        public var filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("filter[policy_name]")
        public var filterPolicyName: String?
        @Named("filter[policy_type]")
        public var filterPolicyType: DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery.FilterPolicyType?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        public var sort: String?

        public init(
            filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            filterPolicyName: String? = nil,
            filterPolicyType: DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery.FilterPolicyType? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil,
            sort: String? = nil
        ) {
            self.filterOrgGroupId = filterOrgGroupId
            self.filterPolicyName = filterPolicyName
            self.filterPolicyType = filterPolicyType
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.sort = sort
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupPolicyCreateData

        public init(data: Datadog.OrgGroupPolicyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupPolicyUpdateData

        public init(data: Datadog.OrgGroupPolicyUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery.FilterPolicyType {
    public var description: String { rawValue }
}

extension DatadogContracts16.V2.OrgGroupPolicies.Request.ListQuery {
    public enum FilterPolicyType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case orgConfig = "org_config"
        case role
    }
}
