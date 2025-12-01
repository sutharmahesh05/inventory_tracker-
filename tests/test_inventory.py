import subprocess

def run_solution():
    result = subprocess.check_output(["bash", "solution.sh"]).decode().strip()
    lines = result.split("\n")
    return {line.split("=")[0]: line.split("=")[1] for line in lines}

def test_total_items():
    output = run_solution()
    assert output["TOTAL_ITEMS"] == "4"

def test_top_item():
    output = run_solution()
    assert output["TOP_ITEM"] == "mangoes"

def test_top_quantity():
    output = run_solution()
    assert output["TOP_QUANTITY"] == "60"
