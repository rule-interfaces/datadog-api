import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppVersionNameRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UpdateAppVersionNameRequestData.TypeValue.versionNames)
        public let type: Datadog.UpdateAppVersionNameRequestData.TypeValue
        public var attributes: Datadog.UpdateAppVersionNameRequestDataAttributes?

        public init(attributes: Datadog.UpdateAppVersionNameRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .versionNames
        }

        private init(type: Datadog.UpdateAppVersionNameRequestData.TypeValue, attributes: Datadog.UpdateAppVersionNameRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateAppVersionNameRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppVersionNameRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case versionNames
    }
}
