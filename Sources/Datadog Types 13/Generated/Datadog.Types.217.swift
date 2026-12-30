public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigTracingUrlConfig: Hashable, Sendable, JSON.Coded {
        public var match: Datadog.RUMSdkConfigMatchOption
        public var propagatorTypes: [Datadog.RUMSdkConfigTracingUrlConfig.PropagatorTypes]

        public init(match: Datadog.RUMSdkConfigMatchOption, propagatorTypes: [Datadog.RUMSdkConfigTracingUrlConfig.PropagatorTypes]) {
            self.match = match
            self.propagatorTypes = propagatorTypes
        }
    }
}

extension Datadog.RUMSdkConfigTracingUrlConfig.PropagatorTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "datadog": .datadog
            case "b3": .b3
            case "b3multi": .b3multi
            case "tracecontext": .tracecontext
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadog: "datadog"
        case .b3: "b3"
        case .b3multi: "b3multi"
        case .tracecontext: "tracecontext"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMSdkConfigTracingUrlConfig {
    public enum PropagatorTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case b3
        case b3multi
        case tracecontext
        case other(String)
    }
}
