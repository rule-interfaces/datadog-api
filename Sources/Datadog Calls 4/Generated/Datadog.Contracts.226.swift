public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Batch: Sendable {
        package let contract: DatadogContracts.API
        package let batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func batch(_ batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.SecurityMonitoring.Batch { .init(contract: contract, batchId: batchId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Batch {
    public func update(data: Datadog.SecurityMonitoringBatchMigrationUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResponse {
        try await self.contract.v2.securityMonitoring.batchMigrations.update(batchId: self.batchId, DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.batchMigrations.delete(batchId: self.batchId) }

    public func cancel() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.batchMigrations.cancel(batchId: self.batchId) }

    public func publish(data: Datadog.SecurityMonitoringBatchMigrationPublishData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationPublishResponse {
        try await self.contract.v2.securityMonitoring.batchMigrations.publish(batchId: self.batchId, DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Request.Publish(data: data))
    }

    public func start() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.batchMigrations.start(batchId: self.batchId) }
}
