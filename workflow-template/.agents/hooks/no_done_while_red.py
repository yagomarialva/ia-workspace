import json
import os
import subprocess
import sys

event = json.load(sys.stdin)

# Evita loop infinito limitando a 3 tentativas
if event.get("executionNum", 0) >= 3:
    print(json.dumps({"decision": "stop"}))
    sys.exit(0)

workspace = event.get("workspacePaths", [os.getcwd()])[0]

# Ajuste o comando de verificação abaixo para o seu projeto (ex: npm test, pytest, docker compose config)
if os.path.exists(os.path.join(workspace, "package.json")):
    cmd = ["npm", "test", "--silent"]
elif os.path.exists(os.path.join(workspace, "pytest.ini")) or os.path.exists(os.path.join(workspace, "pyproject.toml")):
    cmd = ["pytest", "-q"]
else:
    # Sem suíte configurada, libera a finalização
    print(json.dumps({"decision": "stop"}))
    sys.exit(0)

result = subprocess.run(cmd, cwd=workspace, capture_output=True, text=True)
if result.returncode == 0:
    print(json.dumps({"decision": "stop"}))
else:
    tail = (result.stdout + "\n" + result.stderr)[-1500:]
    print(
        json.dumps(
            {
                "decision": "continue",
                "reason": "Os testes falharam. Corrija a causa raiz sem afrouxar asserções.\n" + tail,
            }
        )
    )
