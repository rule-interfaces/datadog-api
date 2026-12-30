public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsGeoIPParser: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public var target: String
        public let type: Datadog.LogsGeoIPParser.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(sources: [String], target: String, isEnabled: Bool? = nil, name: String? = nil) {
            self.sources = sources
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.type = .geoIpParser
        }

        private init(sources: [String], target: String, type: Datadog.LogsGeoIPParser.TypeValue, isEnabled: Bool?, name: String?) {
            self.sources = sources
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.LogsGeoIPParser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsGeoIPParser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoIpParser = "geo-ip-parser"
    }
}
