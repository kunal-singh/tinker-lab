from lab_core import FREE_MODEL, service_client


def main() -> None:
    capabilities = service_client().get_server_capabilities()
    print(capabilities)
    print(f"\nFree model to train on: {FREE_MODEL}")


if __name__ == "__main__":
    main()
