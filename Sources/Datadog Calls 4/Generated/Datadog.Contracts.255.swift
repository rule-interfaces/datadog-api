public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring {
    public struct TerraformStep: Sendable {
        package let contract: DatadogContracts.API
        package let resourceType: String
        package let resourceId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func terraform(_ resourceType: String, _ resourceId: String) -> Datadog.Path.V2.SecurityMonitoring.TerraformStep {
        .init(contract: contract, resourceType: resourceType, resourceId: resourceId)
    }
}

extension Datadog.Path.V2.SecurityMonitoring.TerraformStep {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringTerraformExportResponse {
        try await self.contract.v2.securityMonitoring.terraform.get(resourceType: self.resourceType, resourceId: self.resourceId)
    }
}
