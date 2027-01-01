public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_7
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct CheckRun: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var checkRun: Datadog.Path.V1.CheckRun { .init(contract: contract) }
}

extension Datadog.Path.V1.CheckRun {
    public func create(_ request: [Datadog.ServiceCheck]) async throws(Datadog.Failure) -> Datadog.V1IntakePayloadAccepted { try await self.contract.v1.checkRun.create(request) }
}
