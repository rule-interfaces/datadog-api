public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerTargetGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var isEnabled: Bool
        public var name: String
        public var targets: [Datadog.SensitiveDataScannerGroupTarget]
        public var managementMode: Datadog.SensitiveDataScannerTargetGroupAttributes.ManagementMode?
        public var subscribedRuleLabels: [String]?

        public init(
            description: String,
            isEnabled: Bool,
            name: String,
            targets: [Datadog.SensitiveDataScannerGroupTarget],
            managementMode: Datadog.SensitiveDataScannerTargetGroupAttributes.ManagementMode? = nil,
            subscribedRuleLabels: [String]? = nil
        ) {
            self.description = description
            self.isEnabled = isEnabled
            self.name = name
            self.targets = targets
            self.managementMode = managementMode
            self.subscribedRuleLabels = subscribedRuleLabels
        }
    }
}

extension Datadog.SensitiveDataScannerTargetGroupAttributes.ManagementMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed": .managed
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "managed"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Datadog.SensitiveDataScannerTargetGroupAttributes {
    public enum ManagementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case user
        case other(String)
    }
}
