public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Rum.Application {
    public struct GeoipProcessing: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Application {
    public var geoipProcessing: Datadog.Path.V2.Rum.Application.GeoipProcessing { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Application.GeoipProcessing {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMGeoIPProcessingResponse { try await self.contract.v2.rum.applications.geoipProcessing.get(id: self.id) }

    public func update(data: Datadog.RUMGeoIPProcessingUpdateData) async throws(Datadog.Failure) -> Datadog.RUMGeoIPProcessingResponse {
        try await self.contract.v2.rum.applications.geoipProcessing.update(id: self.id, DatadogContracts10.V2.Rum.Applications.GeoipProcessing.Request.Update(data: data))
    }
}
