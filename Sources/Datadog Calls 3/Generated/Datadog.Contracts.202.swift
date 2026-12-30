public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_13

extension Datadog.Path.V2.Org {
    public struct SamlConfigurations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Org {
    public var samlConfigurations: Datadog.Path.V2.Org.SamlConfigurations { .init(contract: contract) }
}

extension Datadog.Path.V2.Org.SamlConfigurations {
    public func update(data: Datadog.OrgSAMLPreferencesData) async throws(Datadog.Failure) {
        try await self.contract.v2.org.samlConfigurations.update(DatadogContracts16.V2.Org.SamlConfigurations.Request.Update(data: data))
    }
}
