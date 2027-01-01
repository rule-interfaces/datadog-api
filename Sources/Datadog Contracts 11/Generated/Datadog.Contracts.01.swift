public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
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

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func list(
                batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResourcesListResponse
            func create(
                batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResourcesCreateResponse
            func delete(batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Delete) async throws(Datadog.Failure)
            func update(
                batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResourceResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resources"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resources"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resources"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Delete.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resources"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[query]")
        public var filterQuery: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, filterQuery: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterQuery = filterQuery
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationResourcesCreateData

        public init(data: Datadog.SecurityMonitoringBatchMigrationResourcesCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteData

        public init(data: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationResourceUpdateData

        public init(data: Datadog.SecurityMonitoringBatchMigrationResourceUpdateData) {
            self.data = data
        }
    }
}
