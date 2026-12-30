public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Holdout.Runs {
    public struct Cancel: Sendable {
        package let contract: DatadogContracts.API
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Holdout.Runs {
    public var cancel: Datadog.Path.V2.Experiments.Holdout.Runs.Cancel { .init(contract: contract, holdoutId: holdoutId) }
}

extension Datadog.Path.V2.Experiments.Holdout.Runs.Cancel {
    public func callAsFunction() async throws(Datadog.Failure) { try await self.contract.v2.experiments.holdouts.runs.cancel(holdoutId: self.holdoutId) }
}
