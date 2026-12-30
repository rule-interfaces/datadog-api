public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GeoipProcessing: GeoipProcessing.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Datadog.Failure) -> Datadog.RUMGeoIPProcessingResponse
            func update(id: String, _ request: DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Request.Update) async throws(Datadog.Failure) -> Datadog.RUMGeoIPProcessingResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.GeoipProcessing: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
        "geoip_processing"
    }
}

extension DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/applications"
        \.id
        "geoip_processing"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Request.Update.self)
    }
}

extension DatadogContracts18.V2.Rum.Applications.GeoipProcessing {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Applications.GeoipProcessing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMGeoIPProcessingUpdateData

        public init(data: Datadog.RUMGeoIPProcessingUpdateData) {
            self.data = data
        }
    }
}
