Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492190;
	b=pWtTSq8uTEeTBMSC0x3elbh6iok3DgAwLH+VmqFYIrVwmVUnRVZj8dgJelwnIYmM4dEx
	 bNC9iJM0PgvB0yyGcGxqqoZyL1SF/ukdWXO1hH+hR16/DGhrwl8EC25sB4kLK+A4qd64m
	 FYRrlcm1JzPBVxmQyheX3fdLG8ReTmqXFtg++SCmMh65G8sg+/YxB02Yoxvvy48NoSDiz
	 mtIIH6LOqa2M6zG5qF72XIeb8RgVCTNzI2FZ4HA3xHssaLYhNV3R3DAESWfsMTMpyPUSt
	 P30QZ20PxaHbqbBdK886zgzGUd11wm5kIdGymym3OvRtKb6AymBuaALDzdoy/ktwBvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RxHfOf2oDRRTlyLD1qoNKCeBSRrZkCRdFhWtPTTa+/o=;
	b=py1YD9Mhsy+7mmA/zxOjYUsiJJdsNr2FQif41jRpq9K7whQawocV6QrJIZUyfGOOwUta
	 tc8//bEyPglNbPVmVXomJjl0X1A2aV82+aum6maSEjzyTkN4toSpyWxRuQvByL/S54tfF
	 wEFg+uQQaVlttWK9LHKGYu33tfYigfxWnzmG7z9H7pFDke9ZSITTGNzt/UMJNsKV9Ekb4
	 3bQNevMQyJQKS04MG6ubY2x+OwnBokM5Mg29kD3sp9lpHKJdzup8RS109mDOFPA05JGMw
	 d858O1dK5ZJDpftwgd2afaLWY7b+liyukQ+oCh/fzjbVLVk2oPhlhE4bbL5vvCCp9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrF1BPt4;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD0B606A6A2
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD0B606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrF1BPt4
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-953020da262so852665885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492189; x=1799096989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxHfOf2oDRRTlyLD1qoNKCeBSRrZkCRdFhWtPTTa+/o=;
        b=CrF1BPt4J7Z+oGZW/BX3g3rnOpZmJ6qYiKsgvMP2iPXmTc89pxxwLYlKMivS7T/oZ0
         xpHJizB0tnpqOhTB07+VOqESTwFZmxQYOA45ZKNAYi9+4Mmt2o6e3B1gG6Ahu/iIhhlF
         v7nCfI027vspPO0kUAK2G+NzcyZxFy4NyheeSM2HHRiRmX6GVh32T8/l7vSgKfkbpBXD
         l26a/vzwyhXdKc3cNaySNtrvlCYte9qkog5CpXsOGJWf9WvqSslR9eKyZ/AE+A2jn5go
         D4ccMpk4ZFg+eh+eQyfABPmDYp4SqKwR15jxjzvXr754mgd2AzE1GPWyVcmwS0DNNaDT
         aqyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492189; x=1799096989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxHfOf2oDRRTlyLD1qoNKCeBSRrZkCRdFhWtPTTa+/o=;
        b=RoCnEfT5Q1pm24yNOcHOz5YAeUMvmXfVtgZ3egOSjiqmALQhE7iq4nH06k4cMvLQFy
         vUqRBGcQCdutx8ruQJYEhRiVKcfMqvj01bzSxfjLUgnVeWvl4P9t5PaLu6ykkwdpWQRF
         oaLkld58Uo2Q/6PFfp+UeCtnm9ru9+4nhAus3juU2eXCvzkS5AJRyxQPG/VbarjPvuux
         WiTZANcKcw7IaZ1DODHkoJTKQxm37ACjdwWQtdTlsvADr3U4g/lds3JXRAdpnBbURxfb
         s9Vsy9tj8CnC+gUrL9BlflHFXCKFtYK8EsGMoC1FIWzLIWB2GBuUf+qK8bf+7+Pxx0xo
         q8fA==
X-Gm-Message-State: AB4q+uFnF1k2TF69Dd28mUzohmwzQOd8JNn8AW8NEnORP6FrkZYDBJjY
	CIISmNI0hlWcQ9/vGu+27led+OnBLWyLZHSWYa7w8k+OnTUnefJ+skFwFXW+QJUB
X-Gm-Gg: AZFdTZdFz6po34jfYOIB8Pg/Q/PNy63aJmVDLG7AwjopDK05LGGjJT+CssJ8E342k5p
	uIFfsCu/M+pS+aZKrDRnxI9jL0KqIw/T3vrGZQpt3xJIdZ/sA90wAiynDD+r+uTmYFK9z1qgS3s
	gvuXcJ10rN7Sh4gzetIKBWvyN3HFLz+zWjqNo60O9FlK38m++AGB/OX3UvAWYSFPU2m04Xjj37r
	fzQdWY8jYZ40+5OwCix5t+ckpb2P7E13jkY5NwihwOSQ1EgLiOmqu2WtmQV8l4bTGXLQcGBqYyF
	hc7rqvFHc2loISJL5W1eFVZGROa1sqFkRkHVjSQas7uqCfnktg+xa8mx1RfNEZougP6ep47bojK
	D62MmCN7QK6gZ70CpYBg0v+Xc+O1LelogBp5EdFKBrs/8RKpTmKPYrRLO3FPFRz4a4MfxpSaENv
	2B/VgEQXYMwL7fS9kk0JKk1j+NoP93dJdTF7PoEhJUb3Qwv4XoJo3Vy68r1QRN3yPpkxcUJG5DQ
	DX8pOJO0st8gSYHI+CFCrKZZjk/orDjFP0MidNPb2Ec1URhpV2kn4MTRkT0HEkwxXsT++zBX5DA
	Jazjq3CJ8n2u7sYJtKXLhZFsVotQDUv14dYcOsyN75wM5BwEuMm9lB8mSfslXhFthbSAyuNYZ1C
	eIU5GDPFUWfHWRjiiSNJzClf6gTTwbyVdDGR84nAL+AhFoekp0+7Takou2bZ8syCSasYgViLtq/
	3ztC8EGEy6Y/CJTTHZ9hIYFDEaC8T4vq8I36LMc80Cqy7MC4EunvDSVegm9g3912g+aGai
X-Received: by 2002:a05:620a:19a1:b0:953:c101:87ba with SMTP id af79cd13be357-9562b45e8a1mr4155090385a.55.1798492189295;
        Mon, 28 Dec 2026 13:09:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 270/423] sandbox: do not write seremote and rc.xml through a symbolic link
Date: Mon, 28 Dec 2026 16:03:41 -0500
Message-ID: <20261228210648.3758819-270-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

At every start sandboxX.sh writes ~/seremote and
~/.config/openbox/rc.xml by their names.  In a home directory that is
kept with sandbox -H, a program of an earlier sandbox can leave a
symbolic link at one of the names, and the next start then writes
its text to the file that the link names, in the directories of the
new sandbox.

Write each file under a new name and move it into place, which
replaces a link and does not follow it.  The files get the modes
that they had.  A ~/.config or ~/.config/openbox that is a link to a
directory is used as before.

Fixes: d7258412392f ("policycoreutils: sandbox: allow users specify sandbox window size")
Fixes: 9e0c737307e1 ("Swith to using openbox for window manager rather then matchbox")
Reference: ANT-2026-VRZHAJSN
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile               |   1 +
 sandbox/sandboxX.sh            |  18 +++-
 sandbox/tests/test_sandboxX.py | 165 +++++++++++++++++++++++++++++++++
 3 files changed, 181 insertions(+), 3 deletions(-)
 create mode 100644 sandbox/tests/test_sandboxX.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 8de6fab1c067..e910d3490dbf 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -56,6 +56,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) tests/test_default_type.py -v
 	@$(PYTHON) tests/test_savefile.py -v
 	@$(PYTHON) tests/test_exit_status.py -v
+	@$(PYTHON) tests/test_sandboxX.py -v
 	@$(PYTHON) test_sandboxX.py -v
 	sh ./tests/test_seunshare_var_tmp.sh
 	@$(PYTHON) tests/test_save_prompt.py -v
diff --git a/sandbox/sandboxX.sh b/sandbox/sandboxX.sh
index a82d10380952..b972a3ace5d5 100644
--- a/sandbox/sandboxX.sh
+++ b/sandbox/sandboxX.sh
@@ -7,8 +7,21 @@ export TITLE="Sandbox $context -- `grep ^#TITLE: ~/.sandboxrc | /usr/bin/cut -b8
 [ -z "$3" ] && export DPI="96" || export DPI="$3"
 trap "exit 0" HUP
 
+# Write the standard input to the file $2 with the mode $1, less the umask.
+# The file is written under a new name and moved into place, so that a
+# symbolic link at its name, which a program of an earlier sandbox with this
+# home directory may have left there, is replaced and not followed.
+write_file() {
+    local mode tmp
+    mode=`printf %o $(( $1 & ~0$(umask) ))`
+    tmp=`mktemp "$2.XXXXXX"` || return 1
+    cat > "$tmp" && chmod "$mode" "$tmp" && mv -fT "$tmp" "$2" && return 0
+    rm -f "$tmp"
+    return 1
+}
+
 mkdir -p ~/.config/openbox
-cat > ~/.config/openbox/rc.xml << EOF
+write_file 0666 ~/.config/openbox/rc.xml << EOF
 <openbox_config xmlns="http://openbox.org/3.4/rc"
 		xmlns:xi="http://www.w3.org/2001/XInclude">
 <applications>
@@ -48,14 +61,13 @@ if [ "$WAYLAND_NATIVE" == "no" ]; then
             export WAYLAND_DISPLAY=sandbox-x11-only
             export XDG_SESSION_TYPE=x11
         fi
-        cat > ~/seremote << __EOF
+        write_file 0777 ~/seremote << __EOF
 #!/bin/bash -x
 export DISPLAY=$DISPLAY
 export XAUTHORITY="$XAUTHORITY"
 export WAYLAND_DISPLAY=$WAYLAND_DISPLAY
 "\$@"
 __EOF
-        chmod +x ~/seremote
         /usr/share/sandbox/start $HOME/.sandboxrc
         export EXITCODE=$?
         kill -TERM 0
diff --git a/sandbox/tests/test_sandboxX.py b/sandbox/tests/test_sandboxX.py
new file mode 100644
index 000000000000..31cb39bae7ad
--- /dev/null
+++ b/sandbox/tests/test_sandboxX.py
@@ -0,0 +1,165 @@
+import os
+import shutil
+import stat
+import subprocess
+import unittest
+from tempfile import mkdtemp
+
+SANDBOXSH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sandboxX.sh")
+
+
+class SandboxXTests(unittest.TestCase):
+    """sandboxX.sh runs in a home directory that the programs of earlier
+    sandboxes may have written to (sandbox -H): it must not write its own
+    files through the symlinks it finds there."""
+
+    def setUp(self):
+        self.dir = mkdtemp(prefix="sandboxX_test")
+        self.home = os.path.join(self.dir, "home")
+        self.outside = os.path.join(self.dir, "outside")
+        os.mkdir(self.home)
+        os.mkdir(self.outside)
+        self.victim = os.path.join(self.outside, "victim")
+        with open(self.victim, "w") as f:
+            f.write("victim\n")
+        os.chmod(self.victim, 0o600)
+        with open(os.path.join(self.home, ".sandboxrc"), "w") as f:
+            f.write("#! /bin/sh\n#TITLE: test\n")
+
+        # Run a copy of the script that starts stand-ins for the X server,
+        # which only reports its display number, and for the start helper.
+        stubs = {"/usr/bin/Xephyr": "echo 1 >&5", "/usr/share/sandbox/start": "exit 0"}
+        with open(SANDBOXSH) as f:
+            script = f.read()
+        for path, body in stubs.items():
+            stub = os.path.join(self.dir, os.path.basename(path))
+            with open(stub, "w") as f:
+                f.write("#!/bin/sh\n%s\n" % body)
+            os.chmod(stub, 0o755)
+            self.assertIn(path, script)
+            script = script.replace(path, stub)
+        self.script = os.path.join(self.dir, "sandboxX.sh")
+        with open(self.script, "w") as f:
+            f.write(script)
+
+    def tearDown(self):
+        shutil.rmtree(self.dir)
+
+    def run_sandboxX(self, wayland_native="no"):
+        env = dict(os.environ, HOME=self.home)
+        env.pop("WAYLAND_DISPLAY", None)
+        # The script ends with "kill -TERM 0": give it a process group of its own.
+        p = subprocess.Popen(["/bin/bash", self.script, wayland_native], env=env,
+                             stdout=subprocess.PIPE, stderr=subprocess.PIPE,
+                             start_new_session=True)
+        out, err = p.communicate()
+        self.assertEqual(p.returncode, 0, err)
+
+    def assertVictimUntouched(self):
+        with open(self.victim) as f:
+            self.assertEqual(f.read(), "victim\n")
+        self.assertEqual(stat.S_IMODE(os.stat(self.victim).st_mode), 0o600)
+        self.assertEqual(os.listdir(self.outside), ["victim"])
+
+    def assertInstalled(self, path, text, executable):
+        self.assertFalse(os.path.islink(path), "%s is still a symlink" % path)
+        with open(path) as f:
+            self.assertIn(text, f.read())
+        self.assertEqual(os.access(path, os.X_OK), executable)
+        self.assertFalse([name for name in os.listdir(os.path.dirname(path))
+                          if name.startswith(os.path.basename(path) + ".")],
+                         "temporary file left behind")
+
+    def assertSeremoteInstalled(self):
+        self.assertInstalled(os.path.join(self.home, "seremote"), "export DISPLAY=:1\n", True)
+
+    def assertRcXmlInstalled(self):
+        self.assertInstalled(os.path.join(self.home, ".config", "openbox", "rc.xml"),
+                             "</openbox_config>\n", False)
+
+    def test_empty_home(self):
+        "Verify that seremote and rc.xml are written to an empty home"
+        self.run_sandboxX()
+        self.assertSeremoteInstalled()
+        self.assertRcXmlInstalled()
+
+    def test_rewrite(self):
+        "Verify that seremote and rc.xml of an earlier run are replaced"
+        self.run_sandboxX()
+        for name in ["seremote", ".config/openbox/rc.xml"]:
+            with open(os.path.join(self.home, name), "w") as f:
+                f.write("old\n")
+        self.run_sandboxX()
+        self.assertSeremoteInstalled()
+        self.assertRcXmlInstalled()
+
+    def test_seremote_symlink(self):
+        "Verify that seremote is not written through a symlink"
+        os.symlink(self.victim, os.path.join(self.home, "seremote"))
+        self.run_sandboxX()
+        self.assertVictimUntouched()
+        self.assertSeremoteInstalled()
+
+    def test_seremote_symlink_to_directory(self):
+        "Verify that seremote is not created in a symlinked directory"
+        os.symlink(self.outside, os.path.join(self.home, "seremote"))
+        self.run_sandboxX()
+        self.assertVictimUntouched()
+        self.assertSeremoteInstalled()
+
+    def test_rc_xml_symlink(self):
+        "Verify that rc.xml is not written through a symlink"
+        os.makedirs(os.path.join(self.home, ".config", "openbox"))
+        os.symlink(self.victim, os.path.join(self.home, ".config", "openbox", "rc.xml"))
+        self.run_sandboxX("yes")
+        self.assertVictimUntouched()
+        self.assertRcXmlInstalled()
+
+    def test_rc_xml_dangling_symlink(self):
+        "Verify that rc.xml is not created through a dangling symlink"
+        os.makedirs(os.path.join(self.home, ".config", "openbox"))
+        os.symlink(os.path.join(self.outside, "new"), os.path.join(self.home, ".config", "openbox", "rc.xml"))
+        self.run_sandboxX("yes")
+        self.assertVictimUntouched()
+        self.assertRcXmlInstalled()
+
+    def test_openbox_symlink(self):
+        "Verify that a symlinked ~/.config/openbox is used, but not a symlink in it"
+        os.mkdir(os.path.join(self.home, ".config"))
+        linked = os.path.join(self.dir, "openbox")
+        os.mkdir(linked)
+        os.symlink(linked, os.path.join(self.home, ".config", "openbox"))
+        os.symlink(self.victim, os.path.join(linked, "rc.xml"))
+        self.run_sandboxX("yes")
+        self.assertVictimUntouched()
+        self.assertTrue(os.path.islink(os.path.join(self.home, ".config", "openbox")))
+        self.assertRcXmlInstalled()
+        self.assertEqual(os.listdir(linked), ["rc.xml"])
+
+    def test_config_symlink(self):
+        "Verify that a symlinked ~/.config is used"
+        linked = os.path.join(self.dir, "config")
+        os.mkdir(linked)
+        os.symlink(linked, os.path.join(self.home, ".config"))
+        self.run_sandboxX("yes")
+        self.assertTrue(os.path.islink(os.path.join(self.home, ".config")))
+        self.assertRcXmlInstalled()
+        self.assertEqual(os.listdir(linked), ["openbox"])
+
+    def test_umask(self):
+        "Verify that the files get the modes that the umask leaves them"
+        for umask, seremote, rc_xml in ((0o022, 0o755, 0o644), (0o077, 0o700, 0o600)):
+            with self.subTest(umask=oct(umask)):
+                old = os.umask(umask)
+                try:
+                    self.run_sandboxX()
+                finally:
+                    os.umask(old)
+                for name, mode in (("seremote", seremote), (".config/openbox/rc.xml", rc_xml)):
+                    path = os.path.join(self.home, name)
+                    self.assertEqual(stat.S_IMODE(os.stat(path).st_mode), mode, name)
+                    os.unlink(path)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

