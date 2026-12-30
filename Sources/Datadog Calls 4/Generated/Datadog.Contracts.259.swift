public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_7

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public var rules: Datadog.Path.V2.SensitiveDataScanner.Config.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config.Rules {
    public func create(
        data: Datadog.SensitiveDataScannerRuleCreate,
        meta: Datadog.SensitiveDataScannerMetaVersionOnly
    ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerCreateRuleResponse {
        try await self.contract.v2.sensitiveDataScanner.config.rules.create(DatadogContracts19.V2.SensitiveDataScanner.Config.Rules.Request.Create(data: data, meta: meta))
    }
}
