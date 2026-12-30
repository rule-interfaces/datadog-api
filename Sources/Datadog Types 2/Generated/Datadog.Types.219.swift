public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceGeoIP: Hashable, Sendable, JSON.Coded {
        public var geoCity: String?
        public var geoCountryIsoCode: String?
        public var geoLatitude: Double?
        public var geoLongitude: Double?
        public var geoSubdivisionIsoCode: String?
        public var publicIpAddress: String?

        public init(
            geoCity: String? = nil,
            geoCountryIsoCode: String? = nil,
            geoLatitude: Double? = nil,
            geoLongitude: Double? = nil,
            geoSubdivisionIsoCode: String? = nil,
            publicIpAddress: String? = nil
        ) {
            self.geoCity = geoCity
            self.geoCountryIsoCode = geoCountryIsoCode
            self.geoLatitude = geoLatitude
            self.geoLongitude = geoLongitude
            self.geoSubdivisionIsoCode = geoSubdivisionIsoCode
            self.publicIpAddress = publicIpAddress
        }
    }
}
