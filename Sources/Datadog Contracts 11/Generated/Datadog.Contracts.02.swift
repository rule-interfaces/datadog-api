public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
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

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchMigrations: BatchMigrations.Interface, Sendable {
        public protocol Interface {
            var resources: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Resources { get }
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationsListResponse
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResponse
            func update(
                batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResponse
            func delete(batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func cancel(batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func publish(
                batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.Publish
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationPublishResponse
            func start(batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "publish"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request.Publish.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/batch-migrations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "start"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request {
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

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationCreateData

        public init(data: Datadog.SecurityMonitoringBatchMigrationCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationUpdateData

        public init(data: Datadog.SecurityMonitoringBatchMigrationUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.BatchMigrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publish: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationPublishData

        public init(data: Datadog.SecurityMonitoringBatchMigrationPublishData) {
            self.data = data
        }
    }
}
