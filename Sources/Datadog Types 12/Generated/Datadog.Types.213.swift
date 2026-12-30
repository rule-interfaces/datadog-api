public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponseDataAttributesConnectionsItemsDetails: Hashable, Sendable, JSON.Coded {
        public var refTable: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetailsRefTable?
        public var snowflake: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetailsSnowflake?

        public init(
            refTable: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetailsRefTable? = nil,
            snowflake: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetailsSnowflake? = nil
        ) {
            self.refTable = refTable
            self.snowflake = snowflake
        }
    }
}
