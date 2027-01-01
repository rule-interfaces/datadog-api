public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct ModelLabApi: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var modelLabApi: Datadog.Path.V2.ModelLabApi { .init(contract: contract) }
}
