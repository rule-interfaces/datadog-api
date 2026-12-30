public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationHttpDestinationAuthCustomHeader: Hashable, Sendable, JSON.Coded {
        public var headerName: String
        public var headerValue: String
        public let type: Datadog.CustomDestinationHttpDestinationAuthCustomHeader.TypeValue

        public init(headerName: String, headerValue: String) {
            self.headerName = headerName
            self.headerValue = headerValue
            self.type = .customHeader
        }

        private init(headerName: String, headerValue: String, type: Datadog.CustomDestinationHttpDestinationAuthCustomHeader.TypeValue) {
            self.headerName = headerName
            self.headerValue = headerValue
            self.type = type
        }
    }
}

extension Datadog.CustomDestinationHttpDestinationAuthCustomHeader.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationHttpDestinationAuthCustomHeader {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customHeader = "custom_header"
    }
}
