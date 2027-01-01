import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Cases.Types {
    public struct CustomAttributes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases.Types {
    public var customAttributes: Datadog.Path.V2.Cases.Types.CustomAttributes { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Types.CustomAttributes {
    public func list() async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigsResponse { try await self.contract.v2.casesValue.types.customAttributes.list() }
}
