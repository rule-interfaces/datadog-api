public import Byte
public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct BulkExport: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var bulkExport: Datadog.Path.V2.SecurityMonitoring.Rules.BulkExport { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.BulkExport {
    public func callAsFunction(data: Datadog.SecurityMonitoringRuleBulkExportData) async throws(Datadog.Failure) -> [Byte] {
        try await self.contract.v2.securityMonitoring.rules.bulkExport(DatadogContracts2.V2.SecurityMonitoring.Rules.BulkExport.RequestValues.CallAsFunction(data: data))
    }
}
