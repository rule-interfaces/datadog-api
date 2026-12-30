public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetAttributes: Hashable, Sendable, JSON.Coded {
        public var environments: [String]
        public var name: String
        public var risks: Datadog.AssetRisks
        public var type: Datadog.AssetAttributes.TypeValue
        public var arch: String?
        public var operatingSystem: Datadog.AssetOperatingSystem?
        public var teams: [String]?
        public var version: Datadog.AssetVersion?

        public init(
            environments: [String],
            name: String,
            risks: Datadog.AssetRisks,
            type: Datadog.AssetAttributes.TypeValue,
            arch: String? = nil,
            operatingSystem: Datadog.AssetOperatingSystem? = nil,
            teams: [String]? = nil,
            version: Datadog.AssetVersion? = nil
        ) {
            self.environments = environments
            self.name = name
            self.risks = risks
            self.type = type
            self.arch = arch
            self.operatingSystem = operatingSystem
            self.teams = teams
            self.version = version
        }
    }
}

extension Datadog.AssetAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Repository": .repository
            case "Service": .service
            case "Host": .host
            case "HostImage": .hostImage
            case "Image": .image
            case "ServerlessFunction": .serverlessFunction
            case "ServerlessFunctionCode": .serverlessFunctionCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .repository: "Repository"
        case .service: "Service"
        case .host: "Host"
        case .hostImage: "HostImage"
        case .image: "Image"
        case .serverlessFunction: "ServerlessFunction"
        case .serverlessFunctionCode: "ServerlessFunctionCode"
        case .other(let value): value
        }
    }
}

extension Datadog.AssetAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case repository
        case service
        case host
        case hostImage
        case image
        case serverlessFunction
        case serverlessFunctionCode
        case other(String)
    }
}
