public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Wif {
    public struct Terraform: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif {
    public var terraform: Datadog.Path.V2.Wif.Terraform { .init(contract: contract) }
}
