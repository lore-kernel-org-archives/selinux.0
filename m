Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492124;
	b=KLFZZqJTff43rbmja6WR4eQ+WwR/WHOwCHjdQcTPtVXIfoLtKMIcc7AMjusQYAhTK5F4
	 KDRwgpHDsOd9M1zyAss+Zx96N4ff2AjtsjpTADHJcBMpNoQ+qNtu5yF9prqUSrFMHC6a4
	 62Fpvc5wnjbrksZ6cl+gkiKk8NyNL3pvujZI58BLZUMaRiBvR6XXn+RBUYSxvEE67gFEe
	 Cgu2FF7eYpLtoe9uJVSQhfiHOuEDJiJZskp4zeS6WmqH5LhVBXejtoWwyCnHplyzz2vWY
	 3w2awKmfq0eFlO3yBCPRR0ktB+IfwiKrIdeUsTjINX32VZ3j9Q8i4BQMfBeesA2U3iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SLZZw6lmV/c+jQmMz4zL13SiQa1JO0Z6lug/fukrwZY=;
	b=BklisaRIPUHhhpfIesnlpcUxzOc+/Ll5zwzmQEvTnHcBrvdq2NiMvHSUyJglmy2Vg8ri
	 wM36uyC8kO+u4gtjIX+zQkyAo4iXVB5IL6Aq+ojr6HmZjYth2/ftMyibOI5dD9ExLHcxA
	 Q08NdMCy6ZT4CNOOvYYo4vbv7QFMk4SEvVM1XEqqLr+Bao4T9Yoimngp2AmLSmTYPIT3W
	 mAmIrFP4Yk6jrar75Fuj1NUSGWIO1j6naRu+B9y1+EMIE08tqvhnQFeYLyl83YnggJhN4
	 NjxCAGJSl+t62PG+OSmwnjFDTVCk0L6oXWDFdq0bPEMY4w7+DJxI2dpUmIP1j36k22A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfkXNYRk;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDAA606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDAA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfkXNYRk
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-954564905e3so688011385a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492123; x=1799096923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLZZw6lmV/c+jQmMz4zL13SiQa1JO0Z6lug/fukrwZY=;
        b=nfkXNYRkBy3c2NtGP629tneThbYvV2EvsoGeI6LqOAjq8+eLW74gaILz98Y7rqwFuj
         K4bRnXXLDyLutOcqyR+q5zPPE1JcH97VBSOZV15fsvZEYbO+c9qZu0Btd1L+0fwR6Ej9
         SNQI6bNxqELyaprYOrJvb2Nu7ReseuL6BFyJdp2/ICfFeaHN8bVqB8CnSJ5z2CeVVPuB
         0tSnBaHCOju/8AiB5nPnI9q19cJV2EU3+rc3EvBa2BfCeU7B+cSQ1NJ8D92/RT+xolih
         5Tgn2RAEKax95Q9CTq72kJJo7cL2CG1CEOPTO7mH/A05Bv3hik6vq3QS6A00rAZusuB8
         Rc7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492123; x=1799096923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SLZZw6lmV/c+jQmMz4zL13SiQa1JO0Z6lug/fukrwZY=;
        b=CKjzhOSlCnQH8N4Vp1jsg+fN6/W/PooTezwMiGCejDiIDL2/L/PGC3bBQuqouK9EDN
         AlIKOAEuRSZjrJfEErap3c2s5jreg4V9Vef6k3U8+GATikjhLapDrYWMGaws+hpcjQ2X
         JPF2N8d+PnpjctwF6f4TjiljtNfqVIaQa5YdcCV/hU28V/w2NIQSa5W8ZOj7DOjQvz95
         wZihazd80UzGlZhmycPwcs0mgsO6sU1PYq0q1HVRK1bKq+a7+n7/Aqjcz5IHn148DYF9
         nt3NnB/PM7eC6GSTR76TFeO4mlgznTmZWFKLhVAmn1exW5KoHHRoNniViKI8FtgVGHUR
         wytg==
X-Gm-Message-State: AB4q+uH+mT9M0xARQ1uHhJptYnZe4Bd0xSrP966k0ziV1p7WRXEv9drf
	OMUNPDRwJ4amMjJOHSnkL4DuxLWVLZayhdYbj7wWUXMZ8z+dxEFZoogqbM4AKcWt
X-Gm-Gg: AZFdTZcdMlNLqT7yjxzUVgLyuWEvHz8LAcu0Ysb5z4TpcHrQk59F8zWEX9Zbbh/6kf7
	+BnKI++JHGJCcyU50hsuz3Sq74uRbgrQZ+/S7yEjcFnISlIzTis3vltLzf203y1Brr6p6ucncfx
	WXhP2JPmE+jw1Bs9nfb957kwceDTJqKau3ua7LhJmcaifnig8FVoEHl9q/VMcSMB8PkxUyqQn3q
	NnClguJIWfVhxhvduWkbByAqR5lbFCOz/KQ8AijZT2sc3H2p73jFrekD3tZ41X97b/qpDz9ldBt
	6HTLFRYCImfomm9zSNygc8YTCaUWEqvt+XvOIrKmzICt0WlX7+3ofbQ31OLMBV4cLeTUngDDoPi
	ei+Z5AInwtQTgKMsro7y6u6fzKH60hFzRsDn9SOefkCa+D1GQbmmANitEYXP/ZBssvjcfzR3eic
	Xy7EW2crunFt7ynoTCYk/zPooxcYADM8RftmUeXZXNJ6Ce8GvjPEwcz6dePR+Pn+q31LEjVNWyM
	DrQhuRMmEqLVgtXHDqPhxqDV7kkoffBWoRLi8wmo/jph3Tzvji5z7OMqYtFqEcyYwX/SveE0FHZ
	Y7JUYMFDXSrKmQCEfk1m3rD/9cyj9VTMXuH2QqjeVqJJtAsEPXWN1BFaMLqPf2s8/Mcvh859E6+
	X8/K5eupzwSGS2nIH1okoPjfDs/j7fPhPZdCBEQgJ2rCwbTHvJkqMn2VGk5kMWQLt1WScLLs7Kg
	i/hobcoAXaHC2b2wcFynDCojDwBJ83tunyR/NCFl87m+NlAeQiCZwWIQxYc6F+MM12IDHV
X-Received: by 2002:a05:620a:690d:b0:939:6de6:9518 with SMTP id af79cd13be357-9562c001eddmr3946366485a.47.1798492123293;
        Mon, 28 Dec 2026 13:08:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 156/423] gui: list the modules that come after a disabled one
Date: Mon, 28 Dec 2026 16:01:47 -0500
Message-ID: <20261228210648.3758819-156-stephen.smalley.work@gmail.com>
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

With a disabled module in the store, as after "semodule -d", the
Policy Module page of system-config-selinux shows only the modules
that "semodule -lfull" lists before it.  The others are left out
without a word and cannot be removed from the page.

A line of a disabled module has a fourth field,

    400 backup_agent    cil disabled

and load() unpacks each line into three names.  The ValueError ends
the loop and is dropped by the "except: pass" around it.

Take the first three fields of a line.

Reference: ANT-2026-D7N6REQQ
Fixes: 3b5e8fb8421b ("gui: fix parsing of "semodule -lfull" in tab Modules")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 gui/Makefile                   |  1 +
 gui/modulesPage.py             |  3 +-
 gui/tests/test_modules_page.py | 87 ++++++++++++++++++++++++++++++++++
 3 files changed, 90 insertions(+), 1 deletion(-)
 create mode 100644 gui/tests/test_modules_page.py

diff --git a/gui/Makefile b/gui/Makefile
index 2b113428c406..40728718bed4 100644
--- a/gui/Makefile
+++ b/gui/Makefile
@@ -66,3 +66,4 @@ relabel:
 test:
 	$(PYTHON) tests/test_fcontext_page.py -v
 	$(PYTHON) tests/test_config_fallback.py -v
+	$(PYTHON) tests/test_modules_page.py -v
diff --git a/gui/modulesPage.py b/gui/modulesPage.py
index 7ae5a80abf47..38e35cc9a4b3 100644
--- a/gui/modulesPage.py
+++ b/gui/modulesPage.py
@@ -106,7 +106,8 @@ class modulesPage(semanagePage):
             l = fd.readlines()
             fd.close()
             for i in l:
-                priority, module, kind = i.decode('utf-8').split()
+                # a disabled module carries one more field, "disabled"
+                priority, module, kind = i.decode('utf-8').split()[:3]
                 if not (self.match(module, filter) or self.match(priority, filter)):
                     continue
                 iter = self.store.append()
diff --git a/gui/tests/test_modules_page.py b/gui/tests/test_modules_page.py
new file mode 100644
index 000000000000..b47914f9d926
--- /dev/null
+++ b/gui/tests/test_modules_page.py
@@ -0,0 +1,87 @@
+#!/usr/bin/python3
+#
+# Exercise the parsing of "semodule -lfull" done by the Policy Module page.
+# Stand-ins take the place of GTK, of the selinux bindings and of semodule,
+# so no display, no root and no policy store are required.
+
+import io
+import os
+import sys
+import unittest
+from unittest import mock
+
+
+class ListStore(mock.MagicMock):
+    """Keep the rows that the page puts into its store."""
+
+    def clear(self):
+        self.rows = []
+
+    def append(self):
+        self.rows.append({})
+        return self.rows[-1]
+
+    def set_value(self, row, column, value):
+        row[column] = value
+
+
+gi = mock.MagicMock()
+gi.repository.Gtk.ListStore.side_effect = lambda *columns: ListStore()
+sys.modules["gi"] = gi
+sys.modules["gi.repository"] = gi.repository
+sys.modules["selinux"] = mock.MagicMock()
+sys.modules["selinux"].selinux_getpolicytype.return_value = (0, "test")
+
+sys.dont_write_bytecode = True
+sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+
+import modulesPage
+
+MODULES = [
+    ("apache_local", "400", "pp"),
+    ("backup_agent", "400", "cil"),
+    ("site_permissive", "400", "cil"),
+    ("base", "100", "pp"),
+]
+
+
+def load(listing, filter=""):
+    def popen(*args, **kwargs):
+        return mock.Mock(stdout=io.BytesIO(listing.encode()))
+
+    with mock.patch.object(modulesPage, "Popen", popen):
+        page = modulesPage.modulesPage(mock.MagicMock())
+        page.load(filter)
+    return [(row[0], row[1], row[2]) for row in page.store.rows]
+
+
+def lfull(*disabled):
+    return "".join(
+        "%s %-15s %-3s %-8s\n"
+        % (priority, name, kind, "disabled" if name in disabled else "")
+        for name, priority, kind in MODULES)
+
+
+class ModulesPageTests(unittest.TestCase):
+
+    def test_all_enabled(self):
+        self.assertEqual(load(lfull()), MODULES)
+
+    def test_one_disabled(self):
+        for name, priority, kind in MODULES:
+            with self.subTest(disabled=name):
+                self.assertEqual(load(lfull(name)), MODULES)
+
+    def test_all_disabled(self):
+        names = [name for name, priority, kind in MODULES]
+        self.assertEqual(load(lfull(*names)), MODULES)
+
+    def test_filter_past_disabled(self):
+        self.assertEqual(load(lfull("backup_agent"), "base"), MODULES[3:])
+
+    def test_no_modules(self):
+        self.assertEqual(load("No modules.\n"), [])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

