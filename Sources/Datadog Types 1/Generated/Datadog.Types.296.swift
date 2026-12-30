public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelModalities: Hashable, Sendable, JSON.Coded {
        public var input: [String]?
        public var output: [String]?

        public init(input: [String]? = nil, output: [String]? = nil) {
            self.input = input
            self.output = output
        }
    }
}
