import glob
import os
path = "/NPB3.4.3/NPB3.4-OMP/bin/"

apps = glob.glob(path + "*")

for app in apps:
    for it in range(9, 10):
        output_name = app.split("/")[-1] + ".{}.res".format(it)
        cmd = "./get_footprint.sh " + app + " 2>&1 > " + output_name
        print("Executando: {} - IT: {} - Output: {}".format(app, it, output_name))
        print(cmd)
        os.system(cmd)
