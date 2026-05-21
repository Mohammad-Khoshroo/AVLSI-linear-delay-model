import os
import re
import json
import matplotlib.pyplot as plt
import numpy as np

# =======================================================================
TARGET_DIR = r"./simulations/low-power-vs-high-performance/" 
X_PARAM = "scale"
Y_PARAMS = ["p_avg"] 
Y_MULTIPLIER = 1e6 
Y_UNIT = "µ"
# =======================================================================

FILE_PATTERN = r"\.json$"

SI_PREFIX_POWER = {
    'Y': 24, 'Z': 21, 'E': 18, 'P': 15, 'T': 12, 'G': 9, 'M': 6, 'k': 3,
    '': 0, 'm': -3, 'u': -6, 'µ': -6, 'n': -9, 'p': -12, 'f': -15, 'a': -18, 'z': -21, 'y': -24
}

def parse_si_value(val_str):
    val_str = str(val_str).strip()
    match = re.match(r"^([-+]?[0-9]*\.?[0-9]+(?:[eE][-+]?[0-9]+)?)\s*([a-zA-Zµ]?)$", val_str)
    if match:
        num_str, suffix = match.groups()
        num = float(num_str)
        power = SI_PREFIX_POWER.get(suffix, 0)
        return num * (10 ** power)
    return float(val_str)

def plot_data():
    plot_series = {y_param: [] for y_param in Y_PARAMS}
    files_found = False

    if not os.path.exists(TARGET_DIR):
        print(f"Directory not found: {TARGET_DIR}")
        return

    for root, dirs, files in os.walk(TARGET_DIR):
        for file in files:
            if re.search(FILE_PATTERN, file.lower()):
                filepath = os.path.join(root, file)
                dir_name = os.path.basename(root)
                files_found = True

                try:
                    with open(filepath, "r", encoding="utf-8") as jf:
                        data = json.load(jf)

                    records = data.get("records_by_index", {})
                    
                    for y_param in Y_PARAMS:
                        x_values = []
                        y_values = []
                        
                        for index_key, record in records.items():
                            if X_PARAM in record and y_param in record:
                                x_raw = record[X_PARAM].get("raw", record[X_PARAM]) if isinstance(record[X_PARAM], dict) else record[X_PARAM]
                                y_raw = record[y_param].get("raw", record[y_param]) if isinstance(record[y_param], dict) else record[y_param]

                                x_val = parse_si_value(x_raw)
                                y_val = parse_si_value(y_raw) * Y_MULTIPLIER

                                x_values.append(x_val)
                                y_values.append(y_val)

                        sorted_points = sorted(zip(x_values, y_values))
                        if sorted_points:
                            x_values, y_values = zip(*sorted_points)
                            plot_series[y_param].append((list(x_values), list(y_values), dir_name))

                except Exception as e:
                    print(f"Error reading {filepath}: {e}")

    if not files_found:
        print("No JSON files matching the pattern were found.")
        return

    all_series = []
    for y_param in Y_PARAMS:
        for x_vals, y_vals, dir_name in plot_series[y_param]:
            label_str = dir_name if len(Y_PARAMS) == 1 else f"{y_param} ({dir_name})"
            all_series.append((label_str, x_vals, y_vals))

    if not all_series:
        print("No valid data found to plot.")
        return

    unique_x = sorted(list(set(x for _, x_vals, _ in all_series for x in x_vals)))
    x_indices = np.arange(len(unique_x))
    
    aligned_data = []
    for label, x_vals, y_vals in all_series:
        x_y_dict = dict(zip(x_vals, y_vals))
        y_aligned = [x_y_dict.get(ux, 0.0) for ux in unique_x]
        aligned_data.append({'label': label, 'y_vals': y_aligned})

    if len(aligned_data) == 2:
        diff_vals = [abs(y1 - y2) for y1, y2 in zip(aligned_data[0]['y_vals'], aligned_data[1]['y_vals'])]
        aligned_data.append({'label': 'dynamic', 'y_vals': diff_vals})

    num_series = len(aligned_data)
    bar_width = 0.8 / num_series if num_series > 0 else 0.8

    fig, ax = plt.subplots(figsize=(10, 6))

    for i, data in enumerate(aligned_data):
        offset = (i - num_series / 2 + 0.5) * bar_width
        x_positions = x_indices + offset
        
        color = 'salmon' if data['label'] == 'dynamic' else None
        
        bars = ax.bar(
            x_positions, 
            data['y_vals'], 
            width=bar_width, 
            label=data['label'],
            alpha=0.8,
            edgecolor='black',
            color=color
        )
        
        bar_color = bars[0].get_facecolor()
        
        ax.plot(
            x_positions, 
            data['y_vals'], 
            color=bar_color, 
            marker='o', 
            linestyle='-', 
            linewidth=2, 
            markersize=5,
            label='_nolegend_'
        )

    ax.set_xticks(x_indices)
    ax.set_xticklabels([f"{ux:g}" for ux in unique_x])

    ax.set_title(f"{Y_PARAMS[0]} vs {X_PARAM.capitalize()}", fontsize=14, fontweight="bold")
    ax.set_xlabel(X_PARAM.capitalize(), fontsize=12)
    ax.set_ylabel(f"POWER ({Y_UNIT})", fontsize=12)
    ax.grid(True, axis='y', linestyle="--", linewidth=0.5, alpha=0.7)
    
    ax.legend(title="power-type", title_fontsize="11", fontsize="10", loc="best")

    plt.tight_layout()

    output_filename = f"barchart_line_{Y_PARAMS[0]}_vs_{X_PARAM}_diff.png"
    plt.savefig(output_filename, dpi=300, bbox_inches="tight")
    print(f"Plot saved successfully as: {output_filename}")

if __name__ == "__main__":
    plot_data()
