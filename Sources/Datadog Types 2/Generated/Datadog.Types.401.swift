public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponseHttpDestinationAuthCustomHeader: Hashable, Sendable, JSON.Coded {
        public var headerName: String
        public let type: Datadog.CustomDestinationResponseHttpDestinationAuthCustomHeader.TypeValue

        public init(headerName: String) {
            self.headerName = headerName
            self.type = .customHeader
        }

        private init(headerName: String, type: Datadog.CustomDestinationResponseHttpDestinationAuthCustomHeader.TypeValue) {
            self.headerName = headerName
            self.type = type
        }
    }
}

extension Datadog.CustomDestinationResponseHttpDestinationAuthCustomHeader.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationResponseHttpDestinationAuthCustomHeader {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customHeader = "custom_header"
    }
}
