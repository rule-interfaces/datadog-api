public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CriticalAssets: CriticalAssets.Interface, Sendable {
        public protocol Interface {
            var rules: DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules { get }
            func list() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetsResponse
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetResponse
            func get(criticalAssetId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetResponse
            func update(
                criticalAssetId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetResponse
            func delete(criticalAssetId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/critical_assets"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/critical_assets"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/critical_assets"
        \.criticalAssetId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/configuration/critical_assets"
        \.criticalAssetId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/configuration/critical_assets"
        \.criticalAssetId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringCriticalAssetCreateData

        public init(data: Datadog.SecurityMonitoringCriticalAssetCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringCriticalAssetUpdateData

        public init(data: Datadog.SecurityMonitoringCriticalAssetUpdateData) {
            self.data = data
        }
    }
}
