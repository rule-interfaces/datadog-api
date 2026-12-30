public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrameworkHandleAndVersionResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomFrameworkDataHandleAndVersion
        public var id: String
        public let type: Datadog.FrameworkHandleAndVersionResponseData.TypeValue

        public init(attributes: Datadog.CustomFrameworkDataHandleAndVersion, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .customFramework
        }

        private init(attributes: Datadog.CustomFrameworkDataHandleAndVersion, id: String, type: Datadog.FrameworkHandleAndVersionResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FrameworkHandleAndVersionResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FrameworkHandleAndVersionResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customFramework = "custom_framework"
    }
}
