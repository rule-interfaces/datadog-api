public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_7

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public struct Groups: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public var groups: Datadog.Path.V2.SensitiveDataScanner.Config.Groups { .init(contract: contract) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config.Groups {
    public func create(
        data: Datadog.SensitiveDataScannerGroupCreate? = nil,
        meta: Datadog.SensitiveDataScannerMetaVersionOnly? = nil
    ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerCreateGroupResponse {
        try await self.contract.v2.sensitiveDataScanner.config.groups.create(DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Request.Create(data: data, meta: meta))
    }
}
