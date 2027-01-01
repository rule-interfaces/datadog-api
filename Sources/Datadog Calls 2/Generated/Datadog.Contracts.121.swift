public import Datadog_Calls_1

extension Datadog.Path.V2.Integrations {
    public struct Cloudflare: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations {
    public var cloudflare: Datadog.Path.V2.Integrations.Cloudflare { .init(contract: contract) }
}
