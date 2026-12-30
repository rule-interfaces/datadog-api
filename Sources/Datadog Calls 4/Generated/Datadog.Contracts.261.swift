public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22
public import Datadog_Types_7

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public struct Group: Sendable {
        package let contract: DatadogContracts.API
        package let groupId: String
    }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public func group(_ groupId: String) -> Datadog.Path.V2.SensitiveDataScanner.Config.Group { .init(contract: contract, groupId: groupId) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config.Group {
    public func update(
        data: Datadog.SensitiveDataScannerGroupUpdate,
        meta: Datadog.SensitiveDataScannerMetaVersionOnly
    ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerGroupUpdateResponse {
        try await self.contract.v2.sensitiveDataScanner.config.groups.update(groupId: self.groupId, DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Request.Update(data: data, meta: meta))
    }

    public func delete(meta: Datadog.SensitiveDataScannerMetaVersionOnly) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerGroupDeleteResponse {
        try await self.contract.v2.sensitiveDataScanner.config.groups.delete(groupId: self.groupId, DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Request.Delete(meta: meta))
    }
}
