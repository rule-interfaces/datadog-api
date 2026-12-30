public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponseHttpDestinationAuthBasic: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CustomDestinationResponseHttpDestinationAuthBasic.TypeValue

        public init() {
            self.type = .basic
        }

        private init(type: Datadog.CustomDestinationResponseHttpDestinationAuthBasic.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.CustomDestinationResponseHttpDestinationAuthBasic.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationResponseHttpDestinationAuthBasic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
