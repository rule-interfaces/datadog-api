public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_6
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts16.V2.OrgGroupMemberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues.CallAsFunctionQuery,
                _ request: DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.BulkDelete: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/org_group_memberships/bulk_delete"
        HTTP.Query.form(DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.BulkDelete {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[org_group_id]")
        public var filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.filterOrgGroupId = filterOrgGroupId
        }
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.BulkDelete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgGroupMembershipBulkDeleteRequestData]

        public init(data: [Datadog.OrgGroupMembershipBulkDeleteRequestData]) {
            self.data = data
        }
    }
}
