Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492145;
	b=DssHTs1je/ij2xTNlaFeMXbjk5BiEKvS5aoUHs4kxo6n1siKCx+R2wSgs0jxwCweaRS4
	 1haubL8fdA2RHERXW3AhPAAPQZtkEaSRyEQYa3s2cNngTkoLdumFQ93OscLRCVBe/EtBa
	 AckS1xtdiL6S5A7dEAeyUC/APgVs3GzXMYuhe5tAK14sFnoKDr0qA2Ur7iuOQBbqyZ7Cm
	 bAgWQ+w4vKqTKYw+VCqZouk6NnQLVqnl+HBWCOngO++xme3tZOU0XmrlH3DPWDT8sLP5o
	 fv7FEsfc7MtrO0dj+Z2hCT1OGKemMbWbPFTNI7xjcDP96Mm7F16a2D/m4l8KL77fXCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ebB7dpERju3a/3vCjviE9huq2+S48qpNZCtgKpG2WGE=;
	b=bc7jOdalVOfkmc1PZRfpqvNkujftRjCl7/hmZi/W5vFYds0RN6//QVp1u0j0lfaS6gNV
	 X3FmStY8dgH7oK3DgAiDc3rKhV7DnZHm9qIZkky0XJyDRkxzd8aCbs7JWs0SfvaHvrgUO
	 uKAXlNBlOfAvCgq+Dz5s+/0pMHc8fXeGL5j/iY8r6TkFHKtrjnrSmsygf09Rk0JlbBS6C
	 QRDXLJkW+1oyMh+opT0LaIPxZz51sar5s5jjlD3QXxksVLCfmiTaX1UVVG2y1eYGD28X1
	 KK7MUEYSH2tKVAgsTLcEwYZKv/e/VhSm1GBonL1Tn53EjVpZXXaExJX/hXgJyn0b4kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1exZBkM;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB949606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB949606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1exZBkM
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952863b7614so887766685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492144; x=1799096944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebB7dpERju3a/3vCjviE9huq2+S48qpNZCtgKpG2WGE=;
        b=r1exZBkMxPKpJGqF3bzSiEpvoj2HEhUdM2tK77XPve+JSDzLtv4q8nLSUi6v5LERUC
         r3gliOB5XkB/nmXBpwqEI9mI++HAfu0YbvpoNTTOMgY+OylOw+IpDVFrlY43ThL+/I8/
         oJaV9fAoq7Xgdjy2TGsC4zjEGZGfUXT7Jh539kPKMBRAi8oSdOrEqcXrLxNdKIwUCKW9
         cwc0kBqZr7BOTsSPiSBCF+YqXlluBVhIfbZ3Q7mZVIENimagF6JRfiPBrGdJrDja9BkL
         xFo+cczdiP+VxQqyPiihn9PBsljC7H27wwzHd6QwSunzBiNQFv/mEvcYh2O1MMtpCunj
         mJVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492144; x=1799096944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebB7dpERju3a/3vCjviE9huq2+S48qpNZCtgKpG2WGE=;
        b=Bc9fflh53lExkXL7A/gmf4PLkk+Dp+ttZHCQseHXQNdvwRfpFlSw6HelIjBsAmRGhn
         WKylPEiCH6HUvM6+nbhMpGtH9lEcpSRNPGOdo+mZJW3yGSlXLcoiN05VHc64g9H4pzLT
         KVD/Gu81FSGlBUDQWMH+hqDr94q8616tlvyuwAvLm7aFDTGfR/hOOrgfVI/KYPvsWOeW
         WrGg2KIv1RYDLt6CpXBXARTre4VFdXdODDxwYOOGEY828xjZsPRiT++fuRgIBz4bu+Uz
         dZnSJkAcsTQYXJamlKaG685+l4g1ktJnyOL3OCL4issae725HhEhaZSe3O0yQH/x8AXj
         iMkA==
X-Gm-Message-State: AB4q+uFPGZCjT/zT5hArnmRkJMNfs6i4lfF8plh6OUpyPU8TJCBChFHZ
	mq+WHcQLvwsu1IUrBhUGSuJyPs+IMd5/yPGgNPxTRYzskywIop/4JCdWvLwBUm17
X-Gm-Gg: AZFdTZeitOSAyOIb0z8Sn4CPSj1UYcrzo0v+Z5/J6GGYqkmFh+0fUv8ZZmKoJ3ip7gJ
	P7jbrxA7T4Z/pkJ40tCIqOs0CARj5udLti3t+VXMjY1k1IfX4MFjt5k/kIG198I2nTcaFZZTQI9
	56BiH/Aboq47MIywbY2uycj9MCk0Mcx7IRqyvZ5scfv8jTHJeEeQe6fW2w3YSqS2jIpMUSD09by
	fZvSkFQPRXHYOXMvHwGI/w9AbAmBV2ttAYFe+HufkNBql0Lv0uBZ7/xWVS1yH/oGukVmZSTT220
	iwITgwKRBXj2+yce4vUcOCG0OUogHCZQ/HdznQvbyjtVg8S5CMNeb/9uLQqFM6KDek9HrBRvZJO
	h03k0gi+dlUqgaI14qV/8DP8lF5F6Gk/mbCIJqVvUierSfAdOFz3ezKTitr1LXe6TVuN9rMnLdG
	kF7Vixleejof+4f1n5YcBpBzYJOVknYx42Zp/kRYYBTYKVqtqJnxdepSgK/Y5bVN1LZxRqumesT
	PmkVgxXPJUA4N6pzYWlciWXNri3OSLH6X3vAwbf8Xbdz+T/4aF1Yy7RGlLnT8tGJtg1x5w3uut1
	hV1YbXN097u6/MyIN5miPaOfXyWjUVaNiOPSItgQtKTgQLf4nahupB/atU52no8wBMl3eBvQ9IN
	MYjU96TVbLxwgLX5yQkEdU29WaVR9Z1tPByrcOU12Ybq+BkPPBm/z5y6eFzxQWbr3rV/yr7X9ac
	w0V5XnO/5MLz1wKo0NoUYemIPsnadDjtaqP9oiB7MCWwkdW871019wv+tfgRF4y/KzR4RN6UGRc
	Az0kFilSqwtcK0z/A==
X-Received: by 2002:a05:620a:19a1:b0:94c:6de2:7824 with SMTP id af79cd13be357-9562c1f0588mr4069719185a.50.1798492144004;
        Mon, 28 Dec 2026 13:09:04 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:03 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 191/423] sandbox: do not exit with 0 when a signal has ended the command
Date: Mon, 28 Dec 2026 16:02:22 -0500
Message-ID: <20261228210648.3758819-191-stephen.smalley.work@gmail.com>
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

In its default mode, without -M, -X or -Y, sandbox exits with status 0
when the command was ended by a signal: one that crashed, was killed
for using too much memory or ran into a limit looks like one that
succeeded.

    $ sandbox /bin/sh -c 'kill -TERM $$'; echo $?
    0

sandbox takes the exit status out of the status that waitpid() gave
without looking whether the command has exited at all.  Exit with 128
plus the number of the signal in that case, as the shell does and as
seunshare does for the other modes.

Reference: ANT-2026-6UL0I707
Fixes: acca96a135a4 ("sandbox: create a new session for sandboxed processes")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                  |  1 +
 sandbox/sandbox                   |  7 +++-
 sandbox/tests/test_exit_status.py | 67 +++++++++++++++++++++++++++++++
 3 files changed, 73 insertions(+), 2 deletions(-)
 create mode 100644 sandbox/tests/test_exit_status.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index f76530a60d5e..8de6fab1c067 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -55,6 +55,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
 	@$(PYTHON) tests/test_default_type.py -v
 	@$(PYTHON) tests/test_savefile.py -v
+	@$(PYTHON) tests/test_exit_status.py -v
 	@$(PYTHON) test_sandboxX.py -v
 	sh ./tests/test_seunshare_var_tmp.sh
 	@$(PYTHON) tests/test_save_prompt.py -v
diff --git a/sandbox/sandbox b/sandbox/sandbox
index 22996bb004f2..2afc7edbd227 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -930,8 +930,11 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     return rc
                 selinux.setexeccon(self.__execcon)
                 os.execv(self.__cmds[0], self.__cmds)
-            rc = os.waitpid(pid, 0)
-            return os.WEXITSTATUS(rc[1])
+            status = os.waitpid(pid, 0)[1]
+            if os.WIFSIGNALED(status):
+                # as the shell and seunshare do
+                return 128 + os.WTERMSIG(status)
+            return os.WEXITSTATUS(status)
 
         def finish():
             """Save the files that the command has changed and remove the
diff --git a/sandbox/tests/test_exit_status.py b/sandbox/tests/test_exit_status.py
new file mode 100644
index 000000000000..f350eceea560
--- /dev/null
+++ b/sandbox/tests/test_exit_status.py
@@ -0,0 +1,67 @@
+"""Check the exit status of sandbox in its default mode.
+
+Without -M, -X or -Y, sandbox starts the command itself. Its exit status is
+that of the command, and a command that a signal has ended must not look like
+one that succeeded: the status is 128 plus the number of the signal, as from
+the shell and from seunshare.
+"""
+import importlib.machinery
+import importlib.util
+import os
+import signal
+import sys
+import types
+import unittest
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+
+
+def load_sandbox():
+    try:
+        import sepolicy  # noqa: F401
+    except ImportError:
+        # sandbox imports it for the names of the sandbox types, which
+        # nothing here asks for, and it needs setools, which may be missing
+        sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+    path = os.path.join(HERE, "..", "sandbox")
+    loader = importlib.machinery.SourceFileLoader("sandbox_script", path)
+    spec = importlib.util.spec_from_loader("sandbox_script", loader)
+    module = importlib.util.module_from_spec(spec)
+    sys.dont_write_bytecode = True
+    loader.exec_module(module)
+    return module
+
+
+class ExitStatusTests(unittest.TestCase):
+    def setUp(self):
+        self.sandbox = load_sandbox()
+        # the command is started as it is: no context is set for it here
+        self.setexeccon = self.sandbox.selinux.setexeccon
+        self.sandbox.selinux.setexeccon = lambda context: 0
+
+    def tearDown(self):
+        self.sandbox.selinux.setexeccon = self.setexeccon
+
+    def status(self, script):
+        """The exit status of sandbox for a shell that runs the script."""
+        box = self.sandbox.Sandbox()
+        box._Sandbox__cmds = ["/bin/sh", "-c", script]
+        box._Sandbox__execcon = None
+        box._Sandbox__options = types.SimpleNamespace(
+            homedir=None, tmpdir=None, runuserdir=None, shred=False,
+            usecaps=False, X_ind=False, Y_ind=False)
+        sys.stdout.flush()
+        sys.stderr.flush()
+        return box._Sandbox__execute()
+
+    def test_exit_status(self):
+        self.assertEqual(self.status("exit 0"), 0)
+        self.assertEqual(self.status("exit 7"), 7)
+
+    def test_killed_by_signal(self):
+        self.assertEqual(self.status("kill -TERM $$"), 128 + signal.SIGTERM)
+        self.assertEqual(self.status("kill -KILL $$"), 128 + signal.SIGKILL)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

