public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationSubscriptionCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var contentPackId: String
        public var duration: Datadog.SampleLogGenerationSubscriptionCreateAttributes.Duration?

        public init(contentPackId: String, duration: Datadog.SampleLogGenerationSubscriptionCreateAttributes.Duration? = nil) {
            self.contentPackId = contentPackId
            self.duration = duration
        }
    }
}

extension Datadog.SampleLogGenerationSubscriptionCreateAttributes.Duration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1h": ._1H
            case "1d": ._1D
            case "3d": ._3D
            case "7d": ._7D
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1H: "1h"
        case ._1D: "1d"
        case ._3D: "3d"
        case ._7D: "7d"
        case .other(let value): value
        }
    }
}

extension Datadog.SampleLogGenerationSubscriptionCreateAttributes {
    public enum Duration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1H
        case _1D
        case _3D
        case _7D
        case other(String)
    }
}
