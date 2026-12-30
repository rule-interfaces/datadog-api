public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_12
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Findings {
    public struct Mute: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var mute: Datadog.Path.V2.Security.Findings.Mute { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Mute {
    public func update(data: Datadog.MuteFindingsRequestData) async throws(Datadog.Failure) -> Datadog.MuteFindingsResponse {
        try await self.contract.v2.security.findings.mute.update(DatadogContracts1.V2.Security.Findings.Mute.Request.Update(data: data))
    }
}
