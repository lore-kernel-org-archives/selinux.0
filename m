Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492053;
	b=G3mRIq21UXiPHQW5mLvnT83qmwSEeyPnOMmM7wob9of/5EK1I4zCrsA3l41f06B+UCRv
	 gSZIZY+ipQ1bnRIhj9vK1HWeYKgyi1VuSd7siVlFscUcJd+Kua6kV8JBV18jM6K1VIrTr
	 5Q6DZFiv4DiyMrDC9ScYYVvKOvsG/g6WMU5htE3DSUeKTE5kPtLQscba8sMCJj1Z6XNGh
	 bzR05FfU/eThFBBX5O1cYY83MoovOdvM6LFLtZR0iRgaJJ8qJqOSeOPDdbrKfzO/1Ksua
	 4SPvl2zzHbL0x0X1/W9ucR2KXogVWk2IlQlEXh60Q0Twx0nP3cPwubzLKAhlR5pU/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXa6Ox/wv9pOhqrcOD+Ia8txMvm3ppUvKvRtsD43oZA=;
	b=XoVOamkLn+tF7QwhveFw3LJlUvY44iZQTut5H45Zm0jJNBem8skKkg+zTEeTJSEL7VpD
	 vwtQWXI/TRXNBeWW9XPMgqCGtHSx/8zetw9sNLLJm70SYI9FGF9u06IcpanixE+NFvpc5
	 Mfg+ogstAtS/NoxK45RRi9qSx2jy2okAy6InxBzIwbXYO8nq5HnIg/XPxFFh84rmBcjBP
	 EQSUp5uk/gVgVEnPeYPXdZjCje0QpSSIYRJAFT377t4Ps6gR8XjKWfl40UmM4PGuJ3Zdn
	 1Nk34fzXv6iRH2RihuO/XmYysh/Wps6XyG5/BTRSTEr/m6c+X0My2BBJBLWyVJRKMhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0J65wnez;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC39F606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC39F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0J65wnez
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95460a4e78cso689483185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492052; x=1799096852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXa6Ox/wv9pOhqrcOD+Ia8txMvm3ppUvKvRtsD43oZA=;
        b=0J65wnezVHCjPSOGV/kngSBzR5vaAQoQp1aK4EI3lBF+kYkEWvKfZ5Mw3suFTHaTEp
         sUAmz9Rf4a0UiJgKoM2MMP36L8V+hZak1M+V7FTG82jy+kqel55p0WLT36bo49ZYxFWx
         ikQ52llneik+oj9dzGNxRZjS+jeAZVqywACptXIEzIIC8fIngcA7Hj1VTo0jnMv5byX0
         407QYwN45G28U4sKc6XPXn5cRTAbiv0S1sMfqyWvLtJ8Sp4QEsfB2pywEZcqqd2PLg2s
         v6TBQNzND4+P0ILVgcuwNjOyu0wBARmAGKsKJCFbPF/lWELaVgCVjcFnWQDjrYoUDsPz
         OD2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492052; x=1799096852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXa6Ox/wv9pOhqrcOD+Ia8txMvm3ppUvKvRtsD43oZA=;
        b=b2N1/NsuMebJvoAE4fRRus5xMuPo7FEkeyeDy6WuE6yz7BcqMpzQEK+MhzhCs0ZDUI
         Sb/wkfZxzp3ck6SCzc1jiCDVO8cA0xB26kReWdHpzZbCIxIapw23P9SxgTHBkMhxK8HE
         WrD99foZ7+e1YZLw8NeIS+AIpd1o8KFuf0hC8pTBwsuRzYKbnODDIkbBvnRZH2Bxwvlr
         cC0VC/dPVkryVOQwq9Xxc7lCRxZ9g+xquogPpw39/H7q5Wbv5O784d6MfHs2iVnxrdC9
         BelEl4EljkW5CH1gRV3QaPn5/roCHeNu1cF0JBb4kQpmXG8+fEHu92QXEf0ABzQCB+UA
         V0lg==
X-Gm-Message-State: AB4q+uESLBErMUWtydoLkKMrwAD9/YS44IDhoMe9cuFbQBEszkSQPzfO
	/OsuQQGHxiGk/ylkZT+lbHebKU+pqjcA7WrVE7dvkLr/w9dEHbKLkbFNIhUTTz32
X-Gm-Gg: AZFdTZdImZsnjtrJmwpo0hjpZVuFHlzrkeFSBW7le2+wtdJ+lc1UDrVZxsVP4lnIYdW
	kM/lTKuvrYNHdMT5PZSLKxoOQUWsryI/bMhGm//uQ9HiRcEvPDZCz5GtBFu6Md5jwcHv9EDphWe
	E7VDynmU/suXam6QVI5FxXJpmhkoUfMf6BrK/zTLQaRUSwcovm50prGrZW0HISDIVRO4+/UBJbn
	dn6xp7ll1zBvw7C2hKR5X9eGBPENqMSG9gJ3/UQKga3XfOOGPrlKKJsLdKRJIpSpbHj+ovfwfTd
	z3UJlIRNiSWkODDZ4NFCJ6eUhrT3ymXdLr6/KUPClNQhC3qF0mY7JVx+gnNc8klo/RhzUdFaf6P
	pEagz427Ege0WbFX3G/jpWuoRd5Vn+Li4Befnsgon8hKG45N16yOxW38fD8yVUyZa3CxtJih1Vn
	wlvduvxFh/K23Sc6wdx12HXyNv1mBmr054Mg4Kos4KkLIAlD1vcoNR/Z/Ba/tACkBjIW5KlXTkQ
	ZMiTiDM8uia2EyKocTVrVo3K4syJjniTx2yFeZLLtgRD0pI0QPGQIaKizf4eKHfp7wOCR9M+XYP
	Ky+NU+2v2+TpS8hYrRtmjpBRjLU1hZXdJ/tET/44fGYCxpZUJWQJN/c/UVGwpa3C0L+zcqUM9Mg
	OOtindTyrJShxyVkrHxm15JyeAXMnbfnJS/dTjIM+IZBINqLkfR23hKfwyzEWBMTk0JBjU62v3K
	UbKyCoD4Xivm2m3dyJu5BytAeUzsAYoYZhNEOcMbyvRj0j1TFew7sObt1b0Lh7H3csEumP
X-Received: by 2002:a05:620a:408b:b0:94c:e893:69e3 with SMTP id af79cd13be357-9562c4d974bmr3762301785a.66.1798492051672;
        Mon, 28 Dec 2026 13:07:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 037/423] python/sepolicy: generate: run both calls of the pam_ symbol entry
Date: Mon, 28 Dec 2026 15:59:48 -0500
Message-ID: <20261228210648.3758819-37-stephen.smalley.work@gmail.com>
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

sepolicy generate fails for every program that imports a pam_ symbol,
such as login, su, passwd or newrole, with each of --init,
--application, --inetd, --dbus and --cgi:

    $ sepolicy generate --init -n mydaemon /usr/bin/login
    ...
        exec("self.%s" % self.symbols[b])
    NameError: name 'set_use_audit' is not defined

and no file is written.

gen_symbols() runs the entry of the symbol table for a symbol that the
program imports with "self." in front of it.  The entry for pam_ is the
only one that holds two calls, since the two assignments to it were
merged, and the prefix reaches only the first of them.

Write "self." in front of the second call in the entry.

Add a test that looks at use_pam and use_audit for a pam_ symbol with
each of the policy types, and that runs every entry of the table.

Reference: ANT-2026-YTRA0VEB
Fixes: fbaa17b7b51f ("python/sepolicy: generate: drop or merge symbol table overwrites")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |  1 +
 python/sepolicy/sepolicy/generate.py          |  2 +-
 .../sepolicy/tests/test_generate_symbols.py   | 59 +++++++++++++++++++
 3 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_generate_symbols.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 31ab02ebc8b5..7dd7e0f5c08e 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -25,6 +25,7 @@ sepolgen:
 test:
 	@$(PYTHON) test_sepolicy.py -v
 	@$(PYTHON) tests/test_generate_initscript.py -v
+	@$(PYTHON) tests/test_generate_symbols.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index a21bbdffdc1b..89d4f5264661 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -226,7 +226,7 @@ class policy:
         self.symbols["getpwnam"] = "set_use_uid(True)"
         self.symbols["getpwuid"] = "set_use_uid(True)"
         self.symbols["dbus_"] = "set_use_dbus(True)"
-        self.symbols["pam_"] = "set_use_pam(True);set_use_audit(True)"
+        self.symbols["pam_"] = "set_use_pam(True);self.set_use_audit(True)"
         self.symbols["fork"] = "add_process('fork')"
         self.symbols["transition"] = "add_process('transition')"
         self.symbols["sigchld"] = "add_process('sigchld')"
diff --git a/python/sepolicy/tests/test_generate_symbols.py b/python/sepolicy/tests/test_generate_symbols.py
new file mode 100644
index 000000000000..bef9a82ac0a6
--- /dev/null
+++ b/python/sepolicy/tests/test_generate_symbols.py
@@ -0,0 +1,59 @@
+"""Check what sepolicy generate makes of the symbols that a program imports.
+
+gen_symbols() runs the entry of the symbol table for each symbol in the
+output of nm that matches, as a statement on the policy object.
+"""
+import os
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
+
+class GenSymbolsTests(unittest.TestCase):
+    def policy(self, poltype, *symbols):
+        "Return a policy for a program that imports these symbols"
+        policy = generate.policy("mydaemon", poltype)
+        # The program only has to exist: the output of nm is made up.
+        policy.set_program(__file__)
+        out = "".join("%16s U %s\n" % ("", symbol) for symbol in symbols)
+        with mock.patch.object(generate, "Popen") as popen:
+            popen.return_value.communicate.return_value = (out, None)
+            policy.gen_symbols()
+        return policy
+
+    def test_pam(self):
+        for poltype in generate.APPLICATIONS:
+            with self.subTest(poltype=poltype):
+                policy = self.policy(poltype, "pam_start@LIBPAM_1.0")
+                self.assertTrue(policy.use_pam)
+                self.assertTrue(policy.use_audit)
+
+    def test_no_pam(self):
+        policy = self.policy(generate.DAEMON, "openlog@GLIBC_2.17")
+        self.assertTrue(policy.use_syslog)
+        self.assertFalse(policy.use_pam)
+        self.assertFalse(policy.use_audit)
+
+    def test_every_entry(self):
+        "Each entry of the symbol table is a statement that can be run"
+        for symbol in generate.policy("mydaemon", generate.DAEMON).symbols:
+            with self.subTest(symbol=symbol):
+                self.policy(generate.DAEMON, symbol)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

