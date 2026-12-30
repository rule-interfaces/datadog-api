public import Datadog_Calls_1

extension Datadog.Path.V2.ModelLabApi {
    public struct Artifacts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public var artifacts: Datadog.Path.V2.ModelLabApi.Artifacts { .init(contract: contract) }
}
