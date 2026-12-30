public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Datadog.Path.V2.Stegadography {
    public struct GetWidgets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Stegadography {
    public var getWidgets: Datadog.Path.V2.Stegadography.GetWidgets { .init(contract: contract) }
}

extension Datadog.Path.V2.Stegadography.GetWidgets {
    public func callAsFunction(image: HTTP.Body.Multipart.File) async throws(Datadog.Failure) -> Datadog.StegadographyGetWidgetsResponse {
        try await self.contract.v2.stegadography.getWidgets(DatadogContracts20.V2.Stegadography.GetWidgets.RequestValues.CallAsFunction(image: image))
    }
}
