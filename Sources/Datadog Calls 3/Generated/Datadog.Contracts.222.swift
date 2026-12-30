public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_6
public import JSON

extension Datadog.Path.V2 {
    public struct Prodlytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var prodlytics: Datadog.Path.V2.Prodlytics { .init(contract: contract) }
}

extension Datadog.Path.V2.Prodlytics {
    public func create(
        application: Datadog.ProductAnalyticsServerSideEventItemApplication,
        event: Datadog.ProductAnalyticsServerSideEventItemEvent,
        account: Datadog.ProductAnalyticsServerSideEventItemAccount? = nil,
        session: Datadog.ProductAnalyticsServerSideEventItemSession? = nil,
        usr: Datadog.ProductAnalyticsServerSideEventItemUsr? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v2.prodlytics.create(DatadogContracts16.V2.Prodlytics.Request.Create(application: application, event: event, account: account, session: session, usr: usr))
    }
}
