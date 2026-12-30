public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCGeoLocation: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var countryCode: String?
        public var countryName: String?

        public init(city: String? = nil, countryCode: String? = nil, countryName: String? = nil) {
            self.city = city
            self.countryCode = countryCode
            self.countryName = countryName
        }
    }
}
