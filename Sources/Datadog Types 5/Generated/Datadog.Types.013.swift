public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieServiceCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var opsgenieApiKey: String
        public var region: Datadog.OpsgenieServiceCreateAttributes.Region
        public var customUrl: String?

        public init(name: String, opsgenieApiKey: String, region: Datadog.OpsgenieServiceCreateAttributes.Region, customUrl: String? = nil) {
            self.name = name
            self.opsgenieApiKey = opsgenieApiKey
            self.region = region
            self.customUrl = customUrl
        }
    }
}

extension Datadog.OpsgenieServiceCreateAttributes.Region {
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

extension Datadog.OpsgenieServiceCreateAttributes {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case custom
        case other(String)
    }
}
