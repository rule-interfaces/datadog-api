import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot1Opsgenie: Hashable, Sendable, JSON.Coded {
        @Named("service-url")
        public var serviceUrl: String
        public var region: Datadog.ServiceDefinitionV2Dot1Opsgenie.Region?

        public init(serviceUrl: String, region: Datadog.ServiceDefinitionV2Dot1Opsgenie.Region? = nil) {
            self.serviceUrl = serviceUrl
            self.region = region
        }
    }
}

extension Datadog.ServiceDefinitionV2Dot1Opsgenie.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "US": .us
            case "EU": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "US"
        case .eu: "EU"
        case .other(let value): value
        }
    }
}

extension Datadog.ServiceDefinitionV2Dot1Opsgenie {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case other(String)
    }
}
