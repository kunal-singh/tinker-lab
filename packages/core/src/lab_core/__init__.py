import os

import tinker

FREE_MODEL = "thinkingmachines/Inkling-2-Mini:peft:65536:free"


def service_client() -> tinker.ServiceClient:
    if not os.environ.get("TINKER_API_KEY"):
        raise RuntimeError(
            "TINKER_API_KEY is not set. Create a key at "
            "https://tinker-console.thinkingmachines.ai and export it in your shell."
        )
    return tinker.ServiceClient()
