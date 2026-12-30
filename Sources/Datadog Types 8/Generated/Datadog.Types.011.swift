import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppProtectionLevelRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        @Named("protectionLevel")
        public var protectionLevel: Datadog.UpdateAppProtectionLevelRequestDataAttributes.ProtectionLevel

        public init(protectionLevel: Datadog.UpdateAppProtectionLevelRequestDataAttributes.ProtectionLevel) {
            self.protectionLevel = protectionLevel
        }
    }
}

extension Datadog.UpdateAppProtectionLevelRequestDataAttributes.ProtectionLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct_publish": .directPublish
            case "approval_required": .approvalRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .directPublish: "direct_publish"
        case .approvalRequired: "approval_required"
        case .other(let value): value
        }
    }
}

extension Datadog.UpdateAppProtectionLevelRequestDataAttributes {
    public enum ProtectionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case directPublish
        case approvalRequired
        case other(String)
    }
}
