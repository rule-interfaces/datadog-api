public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAstResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var result: Datadog.AstNode

        public init(result: Datadog.AstNode) {
            self.result = result
        }
    }
}
