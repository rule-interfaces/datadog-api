import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecentlyUpdated: RecentlyUpdated.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.RecentlyUpdatedEntitiesResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/entity_context/recently_updated"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Absent(DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.EntityType.siemEntityIdentity)
        public let entityType: DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.EntityType
        public var query: String?
        public var from: String?
        public var to: String?
        public var limit: Int64?
        public var revisions: DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.Revisions?

        public init(
            query: String? = nil,
            from: String? = nil,
            to: String? = nil,
            limit: Int64? = nil,
            revisions: DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.Revisions? = nil
        ) {
            self.query = query
            self.from = from
            self.to = to
            self.limit = limit
            self.revisions = revisions
            self.entityType = .siemEntityIdentity
        }

        private init(
            entityType: DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.EntityType,
            query: String?,
            from: String?,
            to: String?,
            limit: Int64?,
            revisions: DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.Revisions?
        ) {
            self.entityType = entityType
            self.query = query
            self.from = from
            self.to = to
            self.limit = limit
            self.revisions = revisions
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.EntityType {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.Revisions {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery {
    public enum EntityType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case siemEntityIdentity = "siem_entity_identity"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery {
    public enum Revisions: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case latest
        case all
    }
}
