public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_7

extension Datadog.Path.V2.SensitiveDataScanner {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SensitiveDataScanner {
    public var config: Datadog.Path.V2.SensitiveDataScanner.Config { .init(contract: contract) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public func list() async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerGetConfigResponse { try await self.contract.v2.sensitiveDataScanner.config.list() }

    public func update(
        data: Datadog.SensitiveDataScannerReorderConfig,
        meta: Datadog.SensitiveDataScannerMetaVersionOnly
    ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerReorderGroupsResponse {
        try await self.contract.v2.sensitiveDataScanner.config.update(DatadogContracts19.V2.SensitiveDataScanner.Config.Request.Update(data: data, meta: meta))
    }
}
