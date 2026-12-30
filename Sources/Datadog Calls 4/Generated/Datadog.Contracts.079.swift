public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.Security.ApplicationSecurity {
    public struct DataScanner: Sendable {
        package let contract: DatadogContracts.API
        package let scannerId: String
    }
}

extension Datadog.Path.V2.Security.ApplicationSecurity {
    public func dataScanner(_ scannerId: String) -> Datadog.Path.V2.Security.ApplicationSecurity.DataScanner { .init(contract: contract, scannerId: scannerId) }
}

extension Datadog.Path.V2.Security.ApplicationSecurity.DataScanner {
    public func get() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannerResponse {
        try await self.contract.v2.security.applicationSecurity.dataScanners.get(scannerId: self.scannerId)
    }

    public func replace(data: Datadog.ApplicationSecurityDataScannerUpdateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannerResponse {
        try await self.contract.v2.security.applicationSecurity.dataScanners.replace(
            scannerId: self.scannerId,
            DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.applicationSecurity.dataScanners.delete(scannerId: self.scannerId) }
}
