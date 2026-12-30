public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12

extension Datadog.Path.V2.Login.OrgConfigs {
    public struct MaxSessionDuration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Login.OrgConfigs {
    public var maxSessionDuration: Datadog.Path.V2.Login.OrgConfigs.MaxSessionDuration { .init(contract: contract) }
}

extension Datadog.Path.V2.Login.OrgConfigs.MaxSessionDuration {
    public func replace(data: Datadog.MaxSessionDurationUpdateData) async throws(Datadog.Failure) {
        try await self.contract.v2.login.orgConfigs.maxSessionDuration.replace(DatadogContracts14.V2.Login.OrgConfigs.MaxSessionDuration.Request.Replace(data: data))
    }
}
