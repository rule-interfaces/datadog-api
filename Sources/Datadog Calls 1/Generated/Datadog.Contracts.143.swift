import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.CloudSecurityManagement {
    public struct CustomFramework: Sendable {
        package let contract: DatadogContracts.API
        package let handle: String
        package let version: String
    }
}

extension Datadog.Path.V2.CloudSecurityManagement {
    public func customFramework(_ handle: String, _ version: String) -> Datadog.Path.V2.CloudSecurityManagement.CustomFramework { .init(contract: contract, handle: handle, version: version) }
}

extension Datadog.Path.V2.CloudSecurityManagement.CustomFramework {
    public func get() async throws(Datadog.Failure) -> Datadog.GetCustomFrameworkResponse {
        try await self.contract.v2.cloudSecurityManagement.customFrameworks.get(handle: self.handle, version: self.version)
    }

    public func replace(data: Datadog.CustomFrameworkData) async throws(Datadog.Failure) -> Datadog.UpdateCustomFrameworkResponse {
        try await self.contract.v2.cloudSecurityManagement.customFrameworks.replace(
            handle: self.handle,
            version: self.version,
            DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.DeleteCustomFrameworkResponse {
        try await self.contract.v2.cloudSecurityManagement.customFrameworks.delete(handle: self.handle, version: self.version)
    }
}
