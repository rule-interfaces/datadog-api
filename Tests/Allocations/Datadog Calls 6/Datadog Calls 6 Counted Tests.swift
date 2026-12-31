#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Datadog_Calls_1
    import Datadog_Calls_6
    import Datadog_Contracts_23
    import Datadog_Types_1
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import Testing

    extension Allocations {
        @Test
        func `Whether monitors can be deleted`() {
            let api = DatadogContracts.API(sending: { (_: HTTP.Router.Request) async throws(Swift.Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Datadog.Path(api)
            let monitors: Datadog.Joined<Int64> = [1, 2]
            Self.record(
                "Datadog.Path.V1.Monitor.CanDelete.get(monitorIds:)",
                within: {
                    do {
                        Benchmark.consume(try await api.v1.monitor.canDelete.get(DatadogContracts23.V1.Monitor.CanDelete.Request.GetQuery(monitorIds: monitors)))
                    } catch {}
                }
            ) {
                do { Benchmark.consume(try await path.v1.monitor.canDelete.get(monitorIds: monitors)) } catch {}
            }
        }
    }
#endif
