public import Coder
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
    public struct OrgConnections: OrgConnections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.OrgConnections.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OrgConnectionListResponse
            func create(_ request: DatadogContracts16.V2.OrgConnections.Request.Create) async throws(Datadog.Failure) -> Datadog.OrgConnectionResponse
            func update(
                connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts16.V2.OrgConnections.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OrgConnectionResponse
            func delete(connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgConnections: HTTP.Interface {}

extension DatadogContracts16.V2.OrgConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_connections"
        HTTP.Query.form(DatadogContracts16.V2.OrgConnections.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgConnections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/org_connections"
        HTTP.Body.json(DatadogContracts16.V2.OrgConnections.Request.Create.self)
    }
}

extension DatadogContracts16.V2.OrgConnections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org_connections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts16.V2.OrgConnections.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgConnections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_connections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgConnections {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgConnections.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var sinkOrgId: String?
        public var sourceOrgId: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(sinkOrgId: String? = nil, sourceOrgId: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.sinkOrgId = sinkOrgId
            self.sourceOrgId = sourceOrgId
            self.limit = limit
            self.offset = offset
        }
    }
}

extension DatadogContracts16.V2.OrgConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgConnectionCreate

        public init(data: Datadog.OrgConnectionCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.OrgConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgConnectionUpdate

        public init(data: Datadog.OrgConnectionUpdate) {
            self.data = data
        }
    }
}
