import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppSelfServiceRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UpdateAppSelfServiceRequestData.TypeValue.selfService)
        public let type: Datadog.UpdateAppSelfServiceRequestData.TypeValue
        public var attributes: Datadog.UpdateAppSelfServiceRequestDataAttributes?

        public init(attributes: Datadog.UpdateAppSelfServiceRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .selfService
        }

        private init(type: Datadog.UpdateAppSelfServiceRequestData.TypeValue, attributes: Datadog.UpdateAppSelfServiceRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateAppSelfServiceRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppSelfServiceRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfService
    }
}
