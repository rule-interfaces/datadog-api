public import Datadog_Calls_1

extension Datadog.Path.V2.Login {
    public struct OrgConfigs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Login {
    public var orgConfigs: Datadog.Path.V2.Login.OrgConfigs { .init(contract: contract) }
}
