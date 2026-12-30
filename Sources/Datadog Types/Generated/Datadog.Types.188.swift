public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import JSON

extension Datadog {
    public enum NotebookCellCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        indirect case notebookMarkdownCellAttributes(Datadog.NotebookMarkdownCellAttributes)
        indirect case notebookTimeseriesCellAttributes(Datadog.NotebookTimeseriesCellAttributes)
        indirect case notebookToplistCellAttributes(Datadog.NotebookToplistCellAttributes)
        indirect case notebookHeatMapCellAttributes(Datadog.NotebookHeatMapCellAttributes)
        indirect case notebookDistributionCellAttributes(Datadog.NotebookDistributionCellAttributes)
        indirect case notebookLogStreamCellAttributes(Datadog.NotebookLogStreamCellAttributes)
        case other(JSON)
    }
}

extension Datadog.NotebookCellCreateRequestAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["definition"]) {
                    do throws(JSON.Error) {
                        return .notebookMarkdownCellAttributes(try Datadog.NotebookMarkdownCellAttributes.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Datadog.has(json, ["definition"]) {
                    do throws(JSON.Error) {
                        return .notebookTimeseriesCellAttributes(try Datadog.NotebookTimeseriesCellAttributes.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Datadog.has(json, ["definition"]) {
                    do throws(JSON.Error) {
                        return .notebookToplistCellAttributes(try Datadog.NotebookToplistCellAttributes.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Datadog.has(json, ["definition"]) {
                    do throws(JSON.Error) {
                        return .notebookHeatMapCellAttributes(try Datadog.NotebookHeatMapCellAttributes.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Datadog.has(json, ["definition"]) {
                    do throws(JSON.Error) {
                        return .notebookDistributionCellAttributes(try Datadog.NotebookDistributionCellAttributes.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Datadog.has(json, ["definition"]) { return .notebookLogStreamCellAttributes(try Datadog.NotebookLogStreamCellAttributes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notebookMarkdownCellAttributes(let value): try Datadog.NotebookMarkdownCellAttributes.coder.json(value)
                case .notebookTimeseriesCellAttributes(let value): try Datadog.NotebookTimeseriesCellAttributes.coder.json(value)
                case .notebookToplistCellAttributes(let value): try Datadog.NotebookToplistCellAttributes.coder.json(value)
                case .notebookHeatMapCellAttributes(let value): try Datadog.NotebookHeatMapCellAttributes.coder.json(value)
                case .notebookDistributionCellAttributes(let value): try Datadog.NotebookDistributionCellAttributes.coder.json(value)
                case .notebookLogStreamCellAttributes(let value): try Datadog.NotebookLogStreamCellAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
