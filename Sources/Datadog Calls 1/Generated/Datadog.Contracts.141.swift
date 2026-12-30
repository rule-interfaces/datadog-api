import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.CloudSecurityManagement {
    public struct CustomFrameworks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CloudSecurityManagement {
    public var customFrameworks: Datadog.Path.V2.CloudSecurityManagement.CustomFrameworks { .init(contract: contract) }
}

extension Datadog.Path.V2.CloudSecurityManagement.CustomFrameworks {
    public func create(data: Datadog.CustomFrameworkData) async throws(Datadog.Failure) -> Datadog.CreateCustomFrameworkResponse {
        try await self.contract.v2.cloudSecurityManagement.customFrameworks.create(DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Request.Create(data: data))
    }
}
