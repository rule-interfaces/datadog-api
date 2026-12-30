public import Byte
public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring {
    public struct ResourceType: Sendable {
        package let contract: DatadogContracts.API
        package let resourceType: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func resourceType(_ resourceType: String) -> Datadog.Path.V2.SecurityMonitoring.ResourceType { .init(contract: contract, resourceType: resourceType) }
}

extension Datadog.Path.V2.SecurityMonitoring.ResourceType {
    public func bulk(data: Datadog.SecurityMonitoringTerraformBulkExportData) async throws(Datadog.Failure) -> [Byte] {
        try await self.contract.v2.securityMonitoring.terraform.bulk(resourceType: self.resourceType, DatadogContracts3.V2.SecurityMonitoring.Terraform.Request.Bulk(data: data))
    }

    public func convert(data: Datadog.SecurityMonitoringTerraformConvertData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringTerraformExportResponse {
        try await self.contract.v2.securityMonitoring.terraform.convert(resourceType: self.resourceType, DatadogContracts3.V2.SecurityMonitoring.Terraform.Request.Convert(data: data))
    }
}
