public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigSerializedRegex: Hashable, Sendable, JSON.Coded {
        public let rcSerializedType: Datadog.RUMSdkConfigSerializedRegex.RcSerializedType
        public var value: String

        public init(value: String) {
            self.value = value
            self.rcSerializedType = .regex
        }

        private init(rcSerializedType: Datadog.RUMSdkConfigSerializedRegex.RcSerializedType, value: String) {
            self.rcSerializedType = rcSerializedType
            self.value = value
        }
    }
}

extension Datadog.RUMSdkConfigSerializedRegex.RcSerializedType {
    public var description: String { rawValue }
}

extension Datadog.RUMSdkConfigSerializedRegex {
    public enum RcSerializedType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}
