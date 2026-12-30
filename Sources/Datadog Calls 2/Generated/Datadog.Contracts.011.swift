public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Holdout {
    public struct Runs: Sendable {
        package let contract: DatadogContracts.API
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Holdout {
    public var runs: Datadog.Path.V2.Experiments.Holdout.Runs { .init(contract: contract, holdoutId: holdoutId) }
}
