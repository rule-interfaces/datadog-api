public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Scorecard: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var scorecard: Datadog.Path.V2.Scorecard { .init(contract: contract) }
}
