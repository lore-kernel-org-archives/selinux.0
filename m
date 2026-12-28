Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492120;
	b=nkgTLZt/2U/j/gv+9m10qy5s6QbjodKY3njtIzLuF594Mu1gL0vDx+iYYTnS2bLkzG9E
	 XFXqpRJj2y2RnvNXalsKxpM0h33EJ1Bdmzg7VKA/kTZCW+DPKnVQ20HlknN2YgwDSvsdD
	 O00Acjxzc/A6GKq3+UVufBLsjIi/2s1q7gqPokSEbhLsiEM8erNMmm2s3gK4oQeW9eszl
	 /h6al4sCp9PiYfXqYd0e9BKDChSudQNR1fPlVpg/zHiyLXF5/63G6sBGzl6AJhqmHaBmT
	 3ZP28NGybznMy1ajhNtn0mje+iGkoqhyPf5/sKWmjavxhA3DWAtLzX++jSKQkKbgszQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6UgLGCUsEFAbHOQgf52X5w3SsJg9ZVGT/DizH/hzK5k=;
	b=gerbsu1iGQHGA6zMRb1BnFRUYDifDH3OQa7o7kHKqs9+bxEOIJzeao21RXc5WqpxAPQH
	 GbAWObIfsj5yWZMeJvekyfni0mg8Uyjk58xjRDvbXdAbSOAVnr4VAnW+DB7NhTwAj+2rp
	 I29KmgPgpXFhH0QNbSRR8zz+GQ+D30zQI2sX85uLs1Q6oJBIl3yDnhhbd/RyFiIXjvq2s
	 aBYAUXQZa/MUGdd8YzwigBBJN0jRkvUhXjBivJ8P00HPi+ELge3x52YMB/UWFmovxflBn
	 0h25GYTjXSw4Wz56HkFGJoB+olOKWZp0Vdgw7Az0n3Vcza7Xp+TUvrw2REjps4FwTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e6O/Hhgu";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFB6606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFB6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6O/Hhgu
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9543c361cb3so691841185a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492119; x=1799096919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6UgLGCUsEFAbHOQgf52X5w3SsJg9ZVGT/DizH/hzK5k=;
        b=e6O/HhgujuFlQGhQ3zQ3q+2zR6YbxQL/x4dUSklzGrYIFGx1iLGtMhAiANqewP53bC
         xcqRThrgnFF7X0Nf9VmAFkGsqv4eupoHZ5+rs7g+9+4+QUFNNx/xLgVao9XtTD8fav5K
         l0QvXWp0ozvboJYgINkMg87ixIwcYI9r1tap2sOhf+5SIeOspAh87i4NtcDZscIJl/xm
         fo5ziHyLuEmEdc0OEawtiO9xybEYnyOcmGLXpDrV76msPtLi33Ibk2/XMa44SglFQSym
         oazKDXE6gaXtj8ygRJjNCFtR+LSR63z42qg0cVB9NS4BujQ07upPG73nHpDJBxSLHHYh
         Ki7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492119; x=1799096919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6UgLGCUsEFAbHOQgf52X5w3SsJg9ZVGT/DizH/hzK5k=;
        b=cffx3MdQ7PNi1UfqLs9KSoSi6AkkjFhcJnqN+JOGa6ENdgXFYeA1BYODANf3dnNKIs
         UOLTf87RDH93QzZSw0GTWq9REyux+78ny1KjOLIh7kptOplBb+gFeJD1ZT7jm+KH/vMJ
         MqU3LvOYZVMLSwfxHyIEuC2ZRipynCtQlmVjGa3M79YXi+crwnXDe54t3d4LwvL/McqH
         SrUiM1XjUdmHb91DXYIif/z0Jgyk3HCZG5X6g918xSGlbDMnjZrpxKEB/jA8pOw+8HHX
         dVPacHI80Uq/QSsu+NpDQATwlLSdldO8vY2z95Qm4JM3Gr5S6/Bc0rou3lGxNkm2y/Eq
         0bhg==
X-Gm-Message-State: AB4q+uE46wNEFUjmSzse4z3YPz5CdtHacdkPQeR1WBwpn6LyTFFzDI/X
	tRpEw9a3A4WKB8cXS7W8eIUxRWKodi/kLiafEVhCiGVlP+PDiQFIrQFpDLujJgHI
X-Gm-Gg: AZFdTZdq36SXAgP3/DWaeSSF0SuXVeExLA+rIfjGkxYHg1DrXojNjfqvc40cpBukmvm
	PMzHIUaom8ngA5sKqYfFkYggOyrAogftpbQWsRgFY3Y8uW4ge7zd/q7dZVyIh2DEs2T3fQFIsUJ
	KbuFPpo3VDCUX9JTWJMGs0/QALzSBxMrgCTICoX4o8XlZeaOxZiHEUe7urV3Ues4/1cCbHME8Qq
	+y2Oa9KUUKHty9+uJsHCQfuyuj74IK82kp/eg8Jy/5Kvlhyyj4TpgqYIjgYaps9tVEU+pU0NkMK
	Tn14pR1FKQIAG2YGCLsMkU/ELyGhOkFQaqZ+jj1TSNQqy0NC3hiLt69omgO1bsM1DJa4RpdbKSl
	xOAAw8gh4RVSmnPj9v88A1PFzF3y+TeHBfcjXEnBxVjR12lFVXzllinT1IfVMyAZn15Oa5/YNsa
	whYUNJHk93OddHXNfDovk40io1k3kvMQ5VE55SMpo9QRGZk3Bf4yZXMbEYtIp8PNbdDDy8dVIRO
	MjrnmJL1mg2gqPW/gB0ABqOls4UAQTg6lgfvfhaiwduvVx03W7SDnjyNyoiH/cqFazb1kSpqeTe
	5q15sTyETWy/p8+bBZmsM0/2gXESKN29a6JpZk5qtOvhHU7dM5LpBBEU6tZgCUAMIKuM59XOuzG
	dfmI8inU693N9Mb9e98DOzj6X+UWH+9qV8L86/vs8Gfnq9DihbEBDQSRA//j7an7g7z0caHbE92
	Etp2fHq52xkbVyWXShRUHUjdKVmdp5HK7H7Aw4JO07GSKkP4YgzRllwPi3onosQjwWWgWr
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3678574285a.4.1798492119384;
        Mon, 28 Dec 2026 13:08:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 149/423] sepolicy: gui: read the login and user records of a policy without MLS
Date: Mon, 28 Dec 2026 16:01:40 -0500
Message-ID: <20261228210648.3758819-149-stephen.smalley.work@gmail.com>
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

sepolicy gui reads the local customizations in the format of semanage
export, and takes the fields of a login and of a user record from
fixed positions.  For a policy without MLS the records have no level
and no range,

    login -a -s staff_u root
    user -a -R 'staff_r' web_u

and the window does not come up when one of them exists:

    IndexError: list index out of range

With MLS the fields of a user record are mixed up: the level is kept
as the range and the range as the roles.  The range of a login keeps
its quotes, and a login name with a blank is cut at the blank.

Split these two kinds of records into words as semanage import does,
with quotes, and take each field from behind its option.  A record
without a range or a level has none in the window either: the Delete
windows, which are what shows them, already allow for that.

Reference: ANT-2026-S0HR4R8Z
Fixes: 16e3953a7641 ("python/semanage: do not show "None" levels when using a non-MLS policy")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                     |  1 +
 python/sepolicy/sepolicy/gui.py              | 17 +++-
 python/sepolicy/tests/test_gui_customized.py | 88 ++++++++++++++++++++
 3 files changed, 104 insertions(+), 2 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_customized.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 540085d2022e..270bead9bb20 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -26,6 +26,7 @@ test:
 	@$(PYTHON) test_sepolicy.py -v
 	@$(PYTHON) tests/test_generate_initscript.py -v
 	@$(PYTHON) tests/test_generate_symbols.py -v
+	@$(PYTHON) tests/test_gui_customized.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
 
 install: python-build
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 795b1654decc..79efabcc899b 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -39,6 +39,7 @@ import sepolicy.manpage
 import dbus
 import os
 import re
+import shlex
 import unicodedata
 
 PROGNAME = "selinux-python"
@@ -1082,11 +1083,23 @@ class SELinuxGui():
             if rec[0] == "boolean":
                 self.cust_dict["boolean"][rec[-1]] = {"active": rec[2] == "-1"}
             if rec[0] == "login":
-                self.cust_dict["login"][rec[-1]] = {"seuser": rec[3], "range": rec[5]}
+                # -a -s SEUSER [-r 'RANGE'] NAME: the range is there for a
+                # policy with MLS only, and a name with a blank is quoted.
+                words = shlex.split(i)
+                self.cust_dict["login"][words[-1]] = {"seuser": words[words.index("-s") + 1]}
+                if "-r" in words[:-1]:
+                    self.cust_dict["login"][words[-1]]["range"] = words[words.index("-r") + 1]
             if rec[0] == "interface":
                 self.cust_dict["interface"][rec[-1]] = {"type": rec[3]}
             if rec[0] == "user":
-                self.cust_dict["user"][rec[-1]] = {"level": "s0", "range": rec[3], "role": rec[5]}
+                # -a [-L LEVEL -r RANGE] -R 'ROLES' [-P PREFIX] NAME: the
+                # level and the range are there for a policy with MLS only,
+                # and the roles are one quoted word.
+                words = shlex.split(i)
+                self.cust_dict["user"][words[-1]] = {"role": words[words.index("-R") + 1]}
+                for field, option in (("level", "-L"), ("range", "-r")):
+                    if option in words[:-1]:
+                        self.cust_dict["user"][words[-1]][field] = words[words.index(option) + 1]
             if rec[0] == "port":
                 self.cust_dict["port"][(rec[-1], rec[-2])] = {"type": rec[3]}
             if rec[0] == "node":
diff --git a/python/sepolicy/tests/test_gui_customized.py b/python/sepolicy/tests/test_gui_customized.py
new file mode 100644
index 000000000000..ad7732485902
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_customized.py
@@ -0,0 +1,88 @@
+# Check that sepolicy gui reads the login and user records of "semanage
+# export", which it gets at startup and after each update. The records of a
+# policy without MLS have no level and no range.
+#
+# Only the parser is run, on a placeholder for the window, so this needs
+# neither a display, D-Bus, setools nor an SELinux enabled system.
+
+import importlib.util
+import os
+import sys
+import types
+import unittest
+from unittest import mock
+
+# Leave no __pycache__ directory behind in the sepolicy package
+sys.dont_write_bytecode = True
+
+GUI_PY = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sepolicy", "gui.py")
+
+
+def load_gui():
+    # gui.py imports GTK, D-Bus, the selinux bindings and sepolicy (which
+    # requires setools) at module level. The parser uses none of them, so
+    # provide placeholders while the module is loaded.
+    names = ["gi", "gi.repository", "dbus", "selinux",
+             "sepolicy", "sepolicy.sedbus", "sepolicy.network", "sepolicy.manpage"]
+    with mock.patch.dict(sys.modules, {name: mock.MagicMock() for name in names}):
+        spec = importlib.util.spec_from_file_location("sepolicy_gui_under_test", GUI_PY)
+        module = importlib.util.module_from_spec(spec)
+        spec.loader.exec_module(module)
+    return module
+
+
+gui = load_gui()
+
+
+class CustomizedTests(unittest.TestCase):
+
+    def parsed(self, record):
+        # What the window keeps of this record of semanage export
+        kind = record.split()[0]
+        window = types.SimpleNamespace()
+        gui.SELinuxGui.previously_modified_initialize(window, "%s -D\n%s\n" % (kind, record))
+        return window.cust_dict[kind]
+
+    def test_login_without_mls(self):
+        self.assertEqual(self.parsed("login -a -s staff_u root"),
+                         {"root": {"seuser": "staff_u"}})
+
+    def test_login_with_mls(self):
+        self.assertEqual(self.parsed("login -a -s staff_u -r 's0-s0:c0.c1023' root"),
+                         {"root": {"seuser": "staff_u", "range": "s0-s0:c0.c1023"}})
+        self.assertEqual(self.parsed("login -a -s staff_u -r 's0' %wheel"),
+                         {"%wheel": {"seuser": "staff_u", "range": "s0"}})
+
+    def test_login_with_blank(self):
+        self.assertEqual(self.parsed("login -a -s staff_u '%domain users'"),
+                         {"%domain users": {"seuser": "staff_u"}})
+
+    def test_user_without_mls(self):
+        self.assertEqual(self.parsed("user -a -R 'staff_r' web_u"),
+                         {"web_u": {"role": "staff_r"}})
+        self.assertEqual(self.parsed("user -a -R 'staff_r system_r' web_u"),
+                         {"web_u": {"role": "staff_r system_r"}})
+        self.assertEqual(self.parsed("user -a -R 'staff_r' -P staff web_u"),
+                         {"web_u": {"role": "staff_r"}})
+
+    def test_user_with_mls(self):
+        expected = {"level": "s1", "range": "s0-s2", "role": "staff_r"}
+        self.assertEqual(self.parsed("user -a -L s1 -r s0-s2 -R 'staff_r' web_u"),
+                         {"web_u": expected})
+        self.assertEqual(self.parsed("user -a -L s1 -r s0-s2 -R 'staff_r' -P staff web_u"),
+                         {"web_u": expected})
+        self.assertEqual(self.parsed("user -a -L s1 -r s0-s2 -R 'staff_r system_r' -P user web_u"),
+                         {"web_u": dict(expected, role="staff_r system_r")})
+
+    def test_other_records(self):
+        # These are read as before
+        self.assertEqual(self.parsed("boolean -m -1 httpd_can_sendmail"),
+                         {"httpd_can_sendmail": {"active": True}})
+        self.assertEqual(self.parsed("port -a -t http_port_t -r 's0' -p tcp 8089"),
+                         {("8089", "tcp"): {"type": "http_port_t"}})
+        self.assertEqual(self.parsed("interface -a -t netif_t -r 's0' eth9"),
+                         {"eth9": {"type": "netif_t"}})
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

