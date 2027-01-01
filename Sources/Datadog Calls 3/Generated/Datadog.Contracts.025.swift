public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Rum {
    public struct Recover: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var recover: Datadog.Path.V2.Rum.Recover { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Recover {
    public struct Count: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Recover {
    public var count: Datadog.Path.V2.Rum.Recover.Count { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Recover.Count {
    public func create(data: Datadog.RUMRecoveryCountRequestData) async throws(Datadog.Failure) -> Datadog.RUMRecoveryCountResponse {
        try await self.contract.v2.rum.recover.count.create(DatadogContracts10.V2.Rum.Recover.Count.Request.Create(data: data))
    }
}
