public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationUpdateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var status: Datadog.PatchDegradationUpdateRequestDataAttributes.Status?

        public init(description: String? = nil, status: Datadog.PatchDegradationUpdateRequestDataAttributes.Status? = nil) {
            self.description = description
            self.status = status
        }
    }
}

extension Datadog.PatchDegradationUpdateRequestDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "investigating": .investigating
            case "identified": .identified
            case "monitoring": .monitoring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .investigating: "investigating"
        case .identified: "identified"
        case .monitoring: "monitoring"
        case .other(let value): value
        }
    }
}

extension Datadog.PatchDegradationUpdateRequestDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case identified
        case monitoring
        case other(String)
    }
}
