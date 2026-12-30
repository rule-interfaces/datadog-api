public import Datadog_Calls_1

extension Datadog.Path.V2.User {
    public struct Relationships: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.User {
    public var relationships: Datadog.Path.V2.User.Relationships { .init(contract: contract, userId: userId) }
}
