public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.SecurityMonitoring.Batch {
    public struct Resource: Sendable {
        package let contract: DatadogContracts.API
        package let batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Batch {
    public func resource(_ resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.SecurityMonitoring.Batch.Resource {
        .init(contract: contract, batchId: batchId, resourceId: resourceId)
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Batch.Resource {
    public func update(data: Datadog.SecurityMonitoringBatchMigrationResourceUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResourceResponse {
        try await self.contract.v2.securityMonitoring.batchMigrations.resources.update(
            batchId: self.batchId,
            resourceId: self.resourceId,
            DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Update(data: data)
        )
    }
}
