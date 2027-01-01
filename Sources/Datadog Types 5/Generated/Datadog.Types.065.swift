public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var region: Datadog.OpsgenieAccountResponseAttributes.Region?

        public init(region: Datadog.OpsgenieAccountResponseAttributes.Region? = nil) {
            self.region = region
        }
    }
}

extension Datadog.OpsgenieAccountResponseAttributes.Region {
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

extension Datadog.OpsgenieAccountResponseAttributes {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case custom
        case other(String)
    }
}
