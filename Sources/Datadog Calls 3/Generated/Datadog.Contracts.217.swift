public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct PostureManagement: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var postureManagement: Datadog.Path.V2.PostureManagement { .init(contract: contract) }
}
