public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigMatchOption: Hashable, Sendable, JSON.Coded {
        public var rcSerializedType: Datadog.RUMSdkConfigMatchOption.RcSerializedType
        public var value: String

        public init(rcSerializedType: Datadog.RUMSdkConfigMatchOption.RcSerializedType, value: String) {
            self.rcSerializedType = rcSerializedType
            self.value = value
        }
    }
}

extension Datadog.RUMSdkConfigMatchOption.RcSerializedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMSdkConfigMatchOption {
    public enum RcSerializedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case regex
        case other(String)
    }
}
