import geni.portal as portal
import geni.rspec.pg as pg

context = portal.Context()
request = context.makeRequestRSpec()
node = request.RawPC("node0")
node.component_manager_id = "urn:publicid:IDN+emulab.net+authority+cm"
node.hardware_type = "d710"
node.disk_image = "urn:publicid:IDN+emulab.net+image+emulab-ops//UBUNTU24-64-STD"
context.printRequestRSpec(request)
