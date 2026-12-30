public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigPolicyV2Attributes: Hashable, Sendable, JSON.Coded {
        public var configOperations: String
        public var description: String
        public var name: String
        public var query: String
        public var status: Datadog.FleetConfigPolicyV2Attributes.Status
        public var tags: [String]
        public var targetPackages: [Datadog.FleetConfigPolicyV2TargetPackage]
        public var version: Int64
        public var createdAtUnix: Int64?
        public var createdBy: String?
        public var latestReconciliation: Datadog.FleetConfigPolicyV2ReconciliationSummary?
        public var updatedAtUnix: Int64?
        public var updatedBy: String?

        public init(
            configOperations: String,
            description: String,
            name: String,
            query: String,
            status: Datadog.FleetConfigPolicyV2Attributes.Status,
            tags: [String],
            targetPackages: [Datadog.FleetConfigPolicyV2TargetPackage],
            version: Int64,
            createdAtUnix: Int64? = nil,
            createdBy: String? = nil,
            latestReconciliation: Datadog.FleetConfigPolicyV2ReconciliationSummary? = nil,
            updatedAtUnix: Int64? = nil,
            updatedBy: String? = nil
        ) {
            self.configOperations = configOperations
            self.description = description
            self.name = name
            self.query = query
            self.status = status
            self.tags = tags
            self.targetPackages = targetPackages
            self.version = version
            self.createdAtUnix = createdAtUnix
            self.createdBy = createdBy
            self.latestReconciliation = latestReconciliation
            self.updatedAtUnix = updatedAtUnix
            self.updatedBy = updatedBy
        }
    }
}

extension Datadog.FleetConfigPolicyV2Attributes.Status {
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

extension Datadog.FleetConfigPolicyV2Attributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
