public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountsResponse
            func create(
                _ request: DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.TemporalCloudOpenMetricsIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/temporal-cloud-openmetrics/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateData

        public init(data: Datadog.TemporalCloudOpenMetricsIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.TemporalCloudOpenmetrics.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateData

        public init(data: Datadog.TemporalCloudOpenMetricsIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
