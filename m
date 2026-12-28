Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492090;
	b=TTamAnmh5TmMT+jQF0YdgNfoSCMdkVOVF/+j26FMY7VJ80IeWE54bCpH90W4hCfbLOWt
	 h/vJpgTobe6ocoDNjmU/Rd37DsfNK9UTO1REj0fC6rVA5INq6MfgY3F+PTKdEM1PGIKAc
	 ly6ZmrIce5I9HDxSy9X7qghOzAhWc+ga/MlebijXKCY3TYlYCztGNs/ReMdPNEjdzUrmP
	 TtBW283usiU7b+DntSEOElX6IxOGMrOdjaQxMPOtES/iNhOLK8yUalckkfdgPA6tihSO/
	 gIUghZGpnELzM/KLCXTIBzPxeKIedLptzt5RBRfDrI4soF9E4qlSc4L0WT+k6yQGoKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A0SQsFX728MHCjA+GUkaxGBf0t/VSarr8gbwpU415/U=;
	b=Gh3MZwDDyY4fAuC1ca/ryHORtkx8xVrbRK+3SpnvS1QuUGOpJwKzHVtEsKKaRWnbmelB
	 1+8oC/Z/0p96jbS7EVRXOE46YcAtPhElDG+TKmjurl6seYGUiiWhz2XKUNBKm+B0BBN90
	 FQgwvLR+aG+DPk9gyE8du6J4aQaOBFTMfSi5BCfJXgw1LVTpK9KnjFjsp475fu0qH0keg
	 SCFB5FLFBIaw+zzstjSPOgQcbdTtqGDyZwF5HYUhbUEjj+Ddw400uSjEhlQXWuwokL8F1
	 YJx6EjE71slpOQ7W0qsP0r0iRGuSqlxePbj/XCr320CUFurPdLvqSzQbfX2+BgbbHmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jojsOxI7;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AA2606A686
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AA2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jojsOxI7
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952e8420bdbso584596085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492089; x=1799096889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0SQsFX728MHCjA+GUkaxGBf0t/VSarr8gbwpU415/U=;
        b=jojsOxI7/wrZ45XtI4t+FL7ncx1+L4krrBwULYtlzfQCSvWTlprhlLKMjzr6s7QZX3
         0Owrn3esDJaTLPU/t2HWGI7YWy0eIKfYrwYT/E8OGKL9wQtQE/31eMTzfXZ3rmM3OkNp
         TRk/NdHi/TibhHDeWlmDFUuHs6y+2VNQohfoD0xhLawajGjaly1n1/rDh0TajPpfAvrt
         lW4V14c+kAnSfmEyrDmXGuYbGABpevzcaQSarxo2JVFdyJD3yi2anOiFC8d5+mfOdOTG
         xknpRoNcOyJhocBwRFCMn1LYtqcaV7MjXZ94iH5o/KtGFfvdXJy1Vn0ygQU6Se0qWo0M
         KxiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492089; x=1799096889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0SQsFX728MHCjA+GUkaxGBf0t/VSarr8gbwpU415/U=;
        b=T5ZtEDwpWz+RVRf66L+uZyiEMJp5ELyZCx97mYSiBCCQzxpxFf4E7pzOT05toGxCAi
         IU11/TAGEH41IlNNOhmKQovPamiimPzMTt8P/onnaSNiSXa83GY6SaTOyMcMG6akGST4
         UXfqPImNU405pHEGI9+AqQOzNqpJ+iXtpDJFoL2Ffv9Q0jlZYQ1Q1uIkggQgSIThywf4
         7k5G5yjJB/JzhORy5Cfae1RrrAtuCpFk3+RohqDP5nsICU9WTC8RXUObsMoYPLK1ILZQ
         NdFZr4jO/kR+ekLTy6tqYTR5G/pxrBCglpkT97Q3nJKe4/BEGYKMcJajNSB+2edphdNd
         KoRw==
X-Gm-Message-State: AB4q+uHkf62m0MVKzSQqsOFVewJZ2OKOgm0qZBY2DeQoVPyEoShVMyE3
	ojhZitVK17krcLEJV5egSWfxMimKZcmxIy8+H6fl/aq4g75d0POVmLoMSDU+XMKh
X-Gm-Gg: AZFdTZeH4ycuh5rlybGP2+sfTMOvJLv1vz7L2p5HWkmGCN1XGPRomCmYmepPLHMtt2z
	daEobbexrbKi0IrY9LcB+7lll5EzAz+Man6A6WnvxSabaHgDh7YwCUNZz4tWSaEolaimzrwAjat
	oN0HNu63gCO/hcgzwx4Jlhb1jfKOSjCpjtJBFoZgL7TwvUKQuzfugqGDap8fPWAdCF9QZ7KwbIY
	Ha9a6j3k4z2OObZ1quwtmmB1l3zHS1mTCjvDofWdNScIYoeUjTgxgday5gDtrRQBUFkB1TLTNgQ
	9DG9JGHjRZBfcucY11OkUcWjyR5BplOGKOM5vLn2JueqaCc9290rovk3HOigTyLnLMEfBkMYxOz
	cgZ5ybqrT7U5VIaPHy4TsR1xKPst7E3ETTjDcr+RE1JcIrGF+xlPqgSKwXUfXSC1gNv3CcX30a2
	hAreWiQLZc0Wl0u0ttDITVg7AQTbjiLBsnFtbYfmCpvE+Gtd7tJbhUVn9OqxQyNi+qMlW86uGZ2
	YORUEhk4w96leY2361a45PO9gBpUZaGr1t1w4sxpTa4HoBkSUUD+WY5EUM16FU9OUYoxRh+KG8V
	CM82rT/eHADb9iXdHD80hcsAfj7L1t+XgiAfFes9W+guzNGusan9eh0Kve1YIXSq5pDwadFVtDy
	UKs+RUwGvuJipyAaxk61agE3GvYD7NoFYDgAmQR35Ui6/jvDOEntlx1+STKc4ZRl/FjbmvCOnew
	Jds12MmuAUcEEXcYCGuKinqCcm0zPmEpPW9fmGIiS3SKmHEJOCpZ1ZF42v+XFcAiEcxt9EhgpQt
	B3iSWMJLkgEl1TUEBE=
X-Received: by 2002:a05:620a:1707:b0:952:6667:bbe6 with SMTP id af79cd13be357-9562c5d1e70mr3947253285a.36.1798492089569;
        Mon, 28 Dec 2026 13:08:09 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:09 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 100/423] python/sepolicy: generate: write a %post that the shell accepts
Date: Mon, 28 Dec 2026 16:00:51 -0500
Message-ID: <20261228210648.3758819-100-stephen.smalley.work@gmail.com>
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

For every policy type but the five login user roles, the spec file of
sepolicy generate has a syntax error in %post:

    semodule -n -i %{_datadir}/selinux/packages/myapp.pp
    if [ $1 -eq 1 ]; then
    fi

The scriptlet ends at the fi with status 2, after the module is stored
and before load_policy and the relabel of the files.

generate_spec() removes the lines with the name of the SELinux user
from the spec file of a policy that defines none.  Since commit
48306c4ef34b ("python/sepolicy: Add/remove user even when SELinux is
disabled") the semanage user -a line is the only command of an if
block, which stays behind without it.

Write the block on one line, which is removed as a whole.

Reference: ANT-2026-3SG25SOT
Fixes: 48306c4ef34b ("python/sepolicy: Add/remove user even when SELinux is disabled")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                    |  1 +
 python/sepolicy/sepolicy/templates/spec.py  |  4 +-
 python/sepolicy/tests/test_generate_spec.py | 78 +++++++++++++++++++++
 3 files changed, 80 insertions(+), 3 deletions(-)
 create mode 100755 python/sepolicy/tests/test_generate_spec.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 7dd7e0f5c08e..540085d2022e 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -26,6 +26,7 @@ test:
 	@$(PYTHON) test_sepolicy.py -v
 	@$(PYTHON) tests/test_generate_initscript.py -v
 	@$(PYTHON) tests/test_generate_symbols.py -v
+	@$(PYTHON) tests/test_generate_spec.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/templates/spec.py b/python/sepolicy/sepolicy/templates/spec.py
index 92ea8b5e5066..12aecb1d6b3b 100644
--- a/python/sepolicy/sepolicy/templates/spec.py
+++ b/python/sepolicy/sepolicy/templates/spec.py
@@ -44,9 +44,7 @@ install -m 644 %{SOURCE3} %{buildroot}/etc/selinux/targeted/contexts/users/DOMAI
 %post
 semodule -n -i %{_datadir}/selinux/packages/MODULENAME.pp
 # Add the new user defined in DOMAINNAME_u only when the package is installed (not during updates)
-if [ $1 -eq 1 ]; then
-    /usr/sbin/semanage user -a -R DOMAINNAME_r DOMAINNAME_u
-fi
+if [ $1 -eq 1 ]; then /usr/sbin/semanage user -a -R DOMAINNAME_r DOMAINNAME_u; fi
 if /usr/sbin/selinuxenabled ; then
     /usr/sbin/load_policy
     %relabel_files
diff --git a/python/sepolicy/tests/test_generate_spec.py b/python/sepolicy/tests/test_generate_spec.py
new file mode 100755
index 000000000000..eeb2d804ec12
--- /dev/null
+++ b/python/sepolicy/tests/test_generate_spec.py
@@ -0,0 +1,78 @@
+"""Check the scriptlets of the RPM spec file that sepolicy generate writes.
+
+%post and %postun have to be valid shell for every policy type, and only the
+lines about the SELinux user may be missing when the policy defines none.
+"""
+import os
+import re
+import subprocess
+import sys
+import types
+import unittest
+from unittest import mock
+
+# generate.py of this tree, without setools and without a policy
+sys.dont_write_bytecode = True
+HERE = os.path.dirname(os.path.abspath(__file__))
+sepolicy = types.ModuleType("sepolicy")
+sepolicy.__path__ = [os.path.join(HERE, "..", "sepolicy")]
+sepolicy.get_all_types = sepolicy.get_all_attributes = list
+sepolicy.get_all_roles = list
+sepolicy.PORT = None
+sepolicy.info = lambda *args: []
+sys.modules["sepolicy"] = sepolicy
+
+from sepolicy import generate  # noqa: E402
+
+NAME = "myapp"
+
+SPEC_TYPES = [t for t in sorted(generate.poltype) if t != generate.NEWTYPE]
+USER_TYPES = (generate.TUSER, generate.XUSER, generate.AUSER, generate.LUSER, generate.RUSER)
+
+
+class GenerateSpecTests(unittest.TestCase):
+
+    def setUp(self):
+        # generate_spec() asks the rpm database for the version of the policy
+        patcher = mock.patch.object(generate, "get_rpm_nvr_list", return_value=None)
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def scriptlets(self, spec):
+        "Return the %post and %postun scriptlets of a spec file"
+        m = re.search(r"^%post\n(.*?)^%postun\n(.*?)^%files\n", spec, re.M | re.S)
+        self.assertIsNotNone(m, spec)
+        return m.group(1), m.group(2)
+
+    def test_scriptlets_syntax(self):
+        "Verify the scriptlets of every policy type are valid shell"
+        for policy_type in SPEC_TYPES:
+            spec = generate.policy(NAME, policy_type).generate_spec()
+            for section, scriptlet in zip(("%post", "%postun"), self.scriptlets(spec)):
+                with self.subTest(type=generate.poltype[policy_type], section=section):
+                    # rpm macros are plain words for the shell
+                    p = subprocess.run(["sh", "-n"], input=scriptlet, stdout=subprocess.PIPE,
+                                       stderr=subprocess.STDOUT, universal_newlines=True)
+                    self.assertEqual(p.returncode, 0, "%s\n%s" % (p.stdout, scriptlet))
+                    self.assertIn("/usr/sbin/load_policy\n", scriptlet)
+
+    def test_user(self):
+        "Verify the SELinux user is only handled in the spec files of login user roles"
+        add_user = "/usr/sbin/semanage user -a -R %s_r %s_u" % (NAME, NAME)
+        del_user = "/usr/sbin/semanage user -d %s_u\n" % NAME
+        context_file = "/etc/selinux/targeted/contexts/users/%s_u\n" % NAME
+        for policy_type in SPEC_TYPES:
+            spec = generate.policy(NAME, policy_type).generate_spec()
+            post, postun = self.scriptlets(spec)
+            with self.subTest(type=generate.poltype[policy_type]):
+                if policy_type in USER_TYPES:
+                    self.assertIn(add_user, post)
+                    self.assertIn(del_user, postun)
+                    self.assertIn(context_file, spec)
+                else:
+                    self.assertNotIn("semanage user", spec)
+                    self.assertNotIn(context_file, spec)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

