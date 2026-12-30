public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.Security.ApplicationSecurity {
    public struct DataScanners: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.ApplicationSecurity {
    public var dataScanners: Datadog.Path.V2.Security.ApplicationSecurity.DataScanners { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.ApplicationSecurity.DataScanners {
    public func list() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannersResponse { try await self.contract.v2.security.applicationSecurity.dataScanners.list() }

    public func create(data: Datadog.ApplicationSecurityDataScannerCreateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannerResponse {
        try await self.contract.v2.security.applicationSecurity.dataScanners.create(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request.Create(data: data))
    }
}
