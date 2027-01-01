public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Wif {
    public struct Github: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif {
    public var github: Datadog.Path.V2.Wif.Github { .init(contract: contract) }
}
