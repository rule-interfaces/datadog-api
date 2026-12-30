public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct SloStep: Sendable {
        package let contract: DatadogContracts.API
        package let sloId: String
    }
}

extension Datadog.Path.V2 {
    public func slo(_ sloId: String) -> Datadog.Path.V2.SloStep { .init(contract: contract, sloId: sloId) }
}
