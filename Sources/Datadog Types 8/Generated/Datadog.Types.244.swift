public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesetRequestDataAttributesRulesItemsReferenceTableFieldPairsItems: Hashable, Sendable, JSON.Coded {
        public var inputColumn: String
        public var outputKey: String

        public init(inputColumn: String, outputKey: String) {
            self.inputColumn = inputColumn
            self.outputKey = outputKey
        }
    }
}
