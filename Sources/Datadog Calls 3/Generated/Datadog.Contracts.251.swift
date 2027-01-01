public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_22

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public struct StandardPatterns: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config {
    public var standardPatterns: Datadog.Path.V2.SensitiveDataScanner.Config.StandardPatterns { .init(contract: contract) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Config.StandardPatterns {
    public func list() async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerStandardPatternsResponseData { try await self.contract.v2.sensitiveDataScanner.config.standardPatterns.list() }
}
