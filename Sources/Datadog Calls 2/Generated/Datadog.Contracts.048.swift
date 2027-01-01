public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct Twilio: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var twilio: Datadog.Path.V2.IntegrationInterfaces.Twilio { .init(contract: contract) }
}
