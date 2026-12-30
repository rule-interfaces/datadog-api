public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.OrgGroupMemberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func update(_ request: DatadogContracts16.V2.OrgGroupMemberships.Bulk.Request.Update) async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipListResponse
        }
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Bulk: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroupMemberships.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org_group_memberships/bulk"
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupMemberships.Bulk.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Bulk {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgGroupMemberships.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupMembershipBulkUpdateData

        public init(data: Datadog.OrgGroupMembershipBulkUpdateData) {
            self.data = data
        }
    }
}
