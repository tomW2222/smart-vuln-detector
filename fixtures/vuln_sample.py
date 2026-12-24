import subprocess


def run(cmd):
    return subprocess.check_output(cmd, shell=True)


API_KEY = "sk-demo-123456"

result = eval("1 + 1")
