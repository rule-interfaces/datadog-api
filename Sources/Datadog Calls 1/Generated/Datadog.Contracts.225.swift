public import Datadog_Types

extension Datadog.Path.V2.Csm.Onboarding {
    public struct Serverless: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Onboarding {
    public var serverless: Datadog.Path.V2.Csm.Onboarding.Serverless { .init(contract: contract) }
}
