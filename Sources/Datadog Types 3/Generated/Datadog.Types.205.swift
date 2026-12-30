public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormDatastoreConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var datastoreId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var primaryColumnName: String
        public var primaryKeyGenerationStrategy: String

        public init(datastoreId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, primaryColumnName: String, primaryKeyGenerationStrategy: String) {
            self.datastoreId = datastoreId
            self.primaryColumnName = primaryColumnName
            self.primaryKeyGenerationStrategy = primaryKeyGenerationStrategy
        }
    }
}
