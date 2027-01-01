public import Byte
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terraform: Terraform.Interface, Sendable {
        public protocol Interface {
            func bulk(resourceType: String, _ request: DatadogContracts11.V2.SecurityMonitoring.Terraform.Request.Bulk) async throws(Datadog.Failure) -> [Byte]
            func convert(
                resourceType: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Terraform.Request.Convert
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringTerraformExportResponse
            func get(resourceType: String, resourceId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringTerraformExportResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Terraform: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Terraform.Bulk: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/terraform"
        \.resourceType
        "bulk"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Terraform.Request.Bulk.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "zip"), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Terraform.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/terraform"
        \.resourceType
        "convert"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Terraform.Request.Convert.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Terraform.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/terraform"
        \.resourceType
        \.resourceId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Terraform {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Terraform.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bulk: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringTerraformBulkExportData

        public init(data: Datadog.SecurityMonitoringTerraformBulkExportData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Terraform.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Convert: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringTerraformConvertData

        public init(data: Datadog.SecurityMonitoringTerraformConvertData) {
            self.data = data
        }
    }
}
