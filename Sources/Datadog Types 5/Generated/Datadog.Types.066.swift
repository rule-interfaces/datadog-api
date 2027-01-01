public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieServiceResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var customUrl: String?
        public var name: String?
        public var region: Datadog.OpsgenieServiceResponseAttributes.Region?

        public init(customUrl: String? = nil, name: String? = nil, region: Datadog.OpsgenieServiceResponseAttributes.Region? = nil) {
            self.customUrl = customUrl
            self.name = name
            self.region = region
        }
    }
}

extension Datadog.OpsgenieServiceResponseAttributes.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.OpsgenieServiceResponseAttributes {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case custom
        case other(String)
    }
}
