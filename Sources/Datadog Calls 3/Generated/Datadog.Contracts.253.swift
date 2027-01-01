public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_22
public import Datadog_Types_7

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public func rule(_ ruleId: String) -> Datadog.Path.V2.SensitiveDataScanner.Config.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config.Rule {
    public func update(
        data: Datadog.SensitiveDataScannerRuleUpdate,
        meta: Datadog.SensitiveDataScannerMetaVersionOnly
    ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerRuleUpdateResponse {
        try await self.contract.v2.sensitiveDataScanner.config.rules.update(ruleId: self.ruleId, DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Update(data: data, meta: meta))
    }

    public func delete(meta: Datadog.SensitiveDataScannerMetaVersionOnly) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerRuleDeleteResponse {
        try await self.contract.v2.sensitiveDataScanner.config.rules.delete(ruleId: self.ruleId, DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Delete(meta: meta))
    }
}
