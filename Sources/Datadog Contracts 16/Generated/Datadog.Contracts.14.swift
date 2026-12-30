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
    public struct OrgGroupPolicyOverrides: OrgGroupPolicyOverrides.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideListResponse
            func create(_ request: DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.Create) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideResponse
            func get(orgGroupPolicyOverrideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideResponse
            func update(
                orgGroupPolicyOverrideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyOverrideResponse
            func delete(orgGroupPolicyOverrideId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_policy_overrides"
        HTTP.Query.form(DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/org_group_policy_overrides"
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.Create.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_policy_overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org_group_policy_overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupPolicyOverrides.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_group_policy_overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[org_group_id]")
        public var filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("filter[policy_id]")
        public var filterPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        public var sort: String?

        public init(
            filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            filterPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil,
            sort: String? = nil
        ) {
            self.filterOrgGroupId = filterOrgGroupId
            self.filterPolicyId = filterPolicyId
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.sort = sort
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupPolicyOverrideCreateData

        public init(data: Datadog.OrgGroupPolicyOverrideCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyOverrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupPolicyOverrideUpdateData

        public init(data: Datadog.OrgGroupPolicyOverrideUpdateData) {
            self.data = data
        }
    }
}
