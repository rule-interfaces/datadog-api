public import Datadog_Calls_1

extension Datadog.Path.V2.Scorecard {
    public struct Scores: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Scorecard {
    public var scores: Datadog.Path.V2.Scorecard.Scores { .init(contract: contract) }
}
