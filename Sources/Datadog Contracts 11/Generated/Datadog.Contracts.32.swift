import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntityContext: EntityContext.Interface, Sendable {
        public protocol Interface {
            var recentlyUpdated: DatadogContracts11.V2.SecurityMonitoring.EntityContext.RecentlyUpdated { get }
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.EntityContextResponse
            func get(id: String, _ query: DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SingleEntityContextResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/entity_context"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security_monitoring/entity_context/recently_updated")
        "api/v2/security_monitoring/entity_context"
        \.id
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.GetQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Absent(DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.ListQuery.EntityType.siemEntityIdentity)
        public let entityType: DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.ListQuery.EntityType
        public var query: String?
        public var from: String?
        public var to: String?
        public var asOf: String?
        public var limit: Int64?
        public var pageToken: String?

        public init(query: String? = nil, from: String? = nil, to: String? = nil, asOf: String? = nil, limit: Int64? = nil, pageToken: String? = nil) {
            self.query = query
            self.from = from
            self.to = to
            self.asOf = asOf
            self.limit = limit
            self.pageToken = pageToken
            self.entityType = .siemEntityIdentity
        }

        private init(
            entityType: DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.ListQuery.EntityType,
            query: String?,
            from: String?,
            to: String?,
            asOf: String?,
            limit: Int64?,
            pageToken: String?
        ) {
            self.entityType = entityType
            self.query = query
            self.from = from
            self.to = to
            self.asOf = asOf
            self.limit = limit
            self.pageToken = pageToken
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Absent(DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.GetQuery.EntityType.siemEntityIdentity)
        public let entityType: DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.GetQuery.EntityType
        public var from: String?
        public var to: String?
        public var asOf: String?

        public init(from: String? = nil, to: String? = nil, asOf: String? = nil) {
            self.from = from
            self.to = to
            self.asOf = asOf
            self.entityType = .siemEntityIdentity
        }

        private init(entityType: DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.GetQuery.EntityType, from: String?, to: String?, asOf: String?) {
            self.entityType = entityType
            self.from = from
            self.to = to
            self.asOf = asOf
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.ListQuery.EntityType {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.ListQuery {
    public enum EntityType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case siemEntityIdentity = "siem_entity_identity"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.GetQuery.EntityType {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.EntityContext.Request.GetQuery {
    public enum EntityType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case siemEntityIdentity = "siem_entity_identity"
    }
}
