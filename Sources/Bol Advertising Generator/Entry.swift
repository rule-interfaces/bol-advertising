#if Generator
    import OpenAPI_Interface_Command
#endif

@main enum Entry {
}

extension Entry {
    #if Generator
        static func main() async throws(OpenAPI.Generator.Command.Error) {
            if CommandLine.arguments.contains("generate") {
                try Campaign.Copy.write()
            }
            await OpenAPI.Generator.Command.main()
        }
    #else
        static func main() {
            print("Run with --traits Generator.")
        }
    #endif
}
