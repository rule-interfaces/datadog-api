public import JSON
public import JSON_Macros

extension Datadog.Failure.Explanation {
    @Coded(nulls: .omitted)
    @frozen public struct Source: JSON.Coded, Hashable, Sendable {
        public var pointer: String?
        public var parameter: String?
        public var header: String?

        public init(pointer: String? = nil, parameter: String? = nil, header: String? = nil) {
            self.pointer = pointer
            self.parameter = parameter
            self.header = header
        }
    }
}
