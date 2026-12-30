public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2UpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var configOperations: String
        public var name: String
        public var description: String?
        public var query: String?
        public var status: Datadog.FleetConfigPolicyV2UpdateAttributes.Status?
        public var tags: [String]?
        public var targetPackages: [Datadog.FleetConfigPolicyV2TargetPackage]?
        public var version: Int64?

        public init(
            configOperations: String,
            name: String,
            description: String? = nil,
            query: String? = nil,
            status: Datadog.FleetConfigPolicyV2UpdateAttributes.Status? = nil,
            tags: [String]? = nil,
            targetPackages: [Datadog.FleetConfigPolicyV2TargetPackage]? = nil,
            version: Int64? = nil
        ) {
            self.configOperations = configOperations
            self.name = name
            self.description = description
            self.query = query
            self.status = status
            self.tags = tags
            self.targetPackages = targetPackages
            self.version = version
        }
    }
}

extension Datadog.FleetConfigPolicyV2UpdateAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Datadog.FleetConfigPolicyV2UpdateAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
