from pathlib import Path
import tempfile,unittest
from cloudlab_preflight import command,REMOTE

class PreflightBoundaryTests(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.addCleanup(self.tmp.cleanup)
        self.key=Path(self.tmp.name)/'identity';self.key.write_text('not a real credential')
        self.hosts=Path(self.tmp.name)/'known_hosts';self.hosts.write_text('test fixture')
    def cmd(self,**changes):
        args=dict(host='node.example.org',user='researcher',port=22,identity=self.key,known_hosts=self.hosts)
        args.update(changes);return command(**args)
    def test_untrusted_host_and_user_cannot_become_ssh_options(self):
        for host in ['-oProxyCommand=bad','host;bad','x\ny','host $(bad)']:
            with self.assertRaises(ValueError):self.cmd(host=host)
        for user in ['root;bad','-oBad','a@other']:
            with self.assertRaises(ValueError):self.cmd(user=user)
    def test_host_key_and_agent_guards_are_mandatory(self):
        args=self.cmd()
        for flag in ['StrictHostKeyChecking=yes','ForwardAgent=no','BatchMode=yes','PasswordAuthentication=no','IdentitiesOnly=yes']:
            self.assertIn(flag,args)
        self.assertEqual(args[-2:],['bash','-s'])
    def test_missing_private_identity_or_pin_file_rejected(self):
        with self.assertRaises(ValueError):self.cmd(identity=self.key.with_suffix('.pub'))
        with self.assertRaises(ValueError):self.cmd(known_hosts=self.hosts.with_name('absent'))
    def test_ports_reject_invalid_and_boolean_values(self):
        for port in [True,0,65536,'22']:
            with self.assertRaises(ValueError):self.cmd(port=port)
    def test_remote_probe_has_no_deployment_or_cleanup_operations(self):
        for text in ['docker run','docker exec','docker stop','docker rm','docker pull','apt-get','pip install','systemctl','sudo ','reboot','shutdown','rm -','mkdir','chmod','chown']:
            self.assertNotIn(text,REMOTE)
    def test_selected_target_is_one_argv_not_shell_text(self):
        args=self.cmd(port=2222)
        self.assertIn('researcher@node.example.org',args)
        self.assertEqual(args[args.index('-p')+1],'2222')

if __name__=='__main__':unittest.main(verbosity=2)
