public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete.Request.Delete) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleBulkDeleteResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/rules/bulk_delete"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete.Request.Delete.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleBulkDeleteData

        public init(data: Datadog.SecurityMonitoringRuleBulkDeleteData) {
            self.data = data
        }
    }
}
