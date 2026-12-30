Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660242;
	b=X9o+jokP6/uWWm/V97DC+K4923rCqejNzK0ozw4bXoeoWcg8OisTC+ws+sV3zbJgu30n
	 W0j0d+UCCxhObEVvFAYXSqMbm0CHTtuL6iGxazXbdeWkfZjfRKmUOttQzaiU1V8uTe+O7
	 5VEmJ9NPrmMbNMkbKRyAReF6h3CGtC3l70JQV9/cNK84W035f3nvvu6OR6T1wOVC93HQ2
	 BgZo3r8v2u8o2xCnv+CkY/cdrAgQR+D6SnAczwKHNfLSsqwmcs6hP5YVAgdvYD57WzOSJ
	 Qo+ACrZRPvuGrVMNRx+wy6sMWc/c4sijchtZe2oYgSZoy4RsZUSBBRWeVvLKvYlBzdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NIv08hXHuSOnjdLh0NhZh6sfrJZ97fvbPohzPd3VhS0=;
	b=fligEskGUDiHCv/iGAr+Nmtmd6AAhhac7KRzFASWQhCjv16X1HNWNi6x5kg1dB09eM55
	 0MSOl/kKEcq2I+6UIADreWN/ObXYYzrLxCt2tVzSpqi7LENgERURY8LwGffnT5qutpM/G
	 qVR0x5sLcm/Y2I2V/awj/prRcOixAfNvPkaifn3ur1ycIlUUZTZjBXhWBgA7lZ+mDSCrd
	 rHp17G4mi4WqBvnnVbiIGXrRttUz49cN4gYm1UFLIREuoc6A8/bUhHlSG+yZWcNiHkfS/
	 dmMGbxAEg0FvCLpcJCp0mq94bhgTAIXRAdhmvI2yMqnaFYKGiIKn/DqSwt85OZ3xjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRO3DLCE;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DDF606A686
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DDF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRO3DLCE
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-926505c05cbso60948456d6.3
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660241; x=1799265041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIv08hXHuSOnjdLh0NhZh6sfrJZ97fvbPohzPd3VhS0=;
        b=zRO3DLCEDZyz52XwjbauZy8WG+UHQoW5Z5lWgVTakUITbYIAYirFnRNakLW0UsN2/d
         BUO/eZeP5/SPuCLou306gqy2Uv4bXDnAoetl9JXyoK258Y6N5NcSHpzx9Om316LCEyuL
         BCUBlvI0EgvwGzpHbgJOYfdkQ7xxeLAF0XyiDgwOxnTOipsAXvEWPjX4TUXOSBDG/qqp
         MkEoPzfTXfj0xzGNGjZ2GjT/6OFXqaxafrBirzIu6a3tY13GzUTU0mdeCS0woVYkThJo
         45kRRxDcGQpRMYfJkh9UE+giMlL+3crgk0QlD16hOovXPSGgOOeBzyPM64oUYi88qNAS
         k8TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660241; x=1799265041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIv08hXHuSOnjdLh0NhZh6sfrJZ97fvbPohzPd3VhS0=;
        b=uNxG7mybeegqSNWsNwBevNhr1h1TGhKJ4DZ3ScUhEB625CGLhgk57kKdxz0qVQZ8rp
         XSd7AHE5KwClZPjF0rogVin7KJq2KqBOEZxL56oztGJLdfs8/j98y8ybrChNvbki2YzG
         YHN8+fJFlttYAeGUwUI/whaUpKQ87jE1uAc4NXF18Hzi6SmKs4EnYsONNixM/TawOM0V
         JSiVoPix/INpSj/4ho8t0+cyGRB4/1Wblu3ZvcOI5MTGHdriBG3sTWWdNQQMyUSvXF91
         cxF7Ib+mvE1dofQ5x7is/L/C36PJpQQ48f7b/kddyewaj+3EiY6IWt/dtQaGhiQ9MT5M
         D9SA==
X-Gm-Message-State: AB4q+uEO5QCpxCnYqifWmFm0B2BSC6k5KTpjBqIiUvWyA1WJtzflNv7F
	JdjOKznwyEybsMs0BN+7xOdqIzHx8ob59+P4ZH9RzL3QkVvQ9nPKWXwQ3WmlQbHK
X-Gm-Gg: AZFdTZeE5WMK5hXdtCiXI1/tNHAppDayGjP7Na3w0GFDEs66F6AIPVIAIEZKg0eYjsH
	VvJtft9NVW/QB5o2YZyH4HJu8iqoEPxwAAXjIWVGCHbpHj4Xn9b2cL1yhgjUOmBsBDBjrZxIMTB
	jvSSN/wI43QG5XQzz1FdtHv/U3wbvstzQ12aPcvz1zZM+ur4YDie6CgrnbOKIprOZ5juGSkSKlX
	QT/HY1iawN1BkNlI382JGKVyPX7SV9cQD1svZOZyNXbyPc2/hPm4RkLEsPGpaj2lnPTf7OldlE2
	HWUYwWLLcEZPv64Tp5oUkK2WhbBtwq4j2/2FfXn2HctEL4XwI7mhw2cPRx5xXZe6keM0S/WoPQU
	j/w/+G6f1zvF1uLh7/SFx6VlqLNi4RLdLvUEHSzQy6+UrHeT6KVk77nUxmQEkQu1r7/B8X5Dbq8
	K4D/AB7bYO86/lHNabBJUaeyCifbyWPtmTDKLBzjg/KDY6TV9noWHsuHuS7LOC+MuFvU2tjZhrq
	C9hs0abXr32SE8FXeqp3JQRxqTabhDLCFu5MtgfilkxCPJQrKdS86SC9TT4qK9B0vz7cJpCL6lM
	OX5UPkJaTfXh/HiTT5p7ng42PIaotvV2Q7J6wtGzpP8s8guzJyIDyYSdoGXocCiwxzhjbFix6SJ
	xcaecw53BuoZx+CEsv0HThZNoQvunxsEdr33na1WYqHXEyvoHgTdlJrxjycHk8x0ureJYTvm2QF
	cK/3xoCiAoYAA09CrLqLLuslNO2j7ttKGwGFoIPgbAlgzr5yH9PKiHNZg7vZUoR6mlcYCo
X-Received: by 2002:a05:6214:401:b0:924:9973:bea8 with SMTP id 6a1803df08f44-9249fe0572bmr477875616d6.54.1798660240570;
        Wed, 30 Dec 2026 11:50:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 32/37] semanage: disable the reload before module and permissive begin as well
Date: Wed, 30 Dec 2026 14:48:02 -0500
Message-ID: <20261230194807.4107545-33-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

Since commit 7f3e2c33933a semanage -N disables the reload of the
policy before the transaction begins, so that the recovery from an
earlier failed commit, which is made then, does not reload the
previous policy either.  That is done in semanageRecords.begin().

"semanage module" and "semanage permissive" do not call it when they
are run by themselves.  libsemanage begins the transaction for the
first change to the modules, with the reload still enabled, and the
option only takes effect at the commit.  Their -N still has the
recovery try to load the previous policy.  Within "semanage import"
the transaction is begun by the import, and the option works.

Call begin() before the first change in the methods of moduleRecords
and permissiveRecords that change the modules.  It does nothing
within an import.

The test has every load of a policy refused, as the existing one for
an import does, and has a commit fail before each of: disabling a
module, adding and deleting a permissive type, and adding and
removing a module.  None of them may run the policy loader.

Fixes: 7f3e2c33933a ("semodule, setsebool, semanage: disable the reload before the transaction begins")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/seobject.py              |  9 ++-
 python/semanage/test-import-deletions.py | 73 +++++++++++++++++++-----
 2 files changed, 66 insertions(+), 16 deletions(-)

diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 5c1f02a030ec..7788dc68080f 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -339,7 +339,9 @@ class semanageRecords:
             return
         # Before the transaction begins, not only before the commit:
         # beginning a transaction recovers from an earlier failed commit,
-        # which reloads the previous policy.
+        # which reloads the previous policy. libsemanage begins one by
+        # itself for a change to the modules that is made outside of one,
+        # so those begin it here first as well.
         if self.noreload:
             semanage_set_reload(self.sh, 0)
         rc = semanage_begin_transaction(self.sh)
@@ -452,11 +454,13 @@ class moduleRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Invalid priority %d (needs to be between 1 and 999)") % priority)
 
+        self.begin()
         rc = semanage_module_install_file(self.sh, file)
         if rc >= 0:
             self.commit()
 
     def set_enabled(self, module, enable):
+        self.begin()
         for m in module.split():
             rc, key = semanage_module_key_create(self.sh)
             if rc < 0:
@@ -479,6 +483,7 @@ class moduleRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Invalid priority %d (needs to be between 1 and 999)") % priority)
 
+        self.begin()
         for m in module.split():
             rc = semanage_module_remove(self.sh, m)
             if rc < 0 and rc != -2:
@@ -550,6 +555,7 @@ class permissiveRecords(semanageRecords):
         name = "permissive_%s" % type
         modtxt = "(typepermissive %s)" % type
 
+        self.begin()
         rc = semanage_module_install(self.sh, modtxt.encode("utf-8"), name, "cil")
         if rc >= 0:
             self.commit()
@@ -558,6 +564,7 @@ class permissiveRecords(semanageRecords):
             raise ValueError(_("Could not set permissive domain %s (module installation failed)") % name)
 
     def delete(self, name):
+        self.begin()
         for n in name.split():
             rc = semanage_module_remove(self.sh, "permissive_%s" % n)
             if rc < 0:
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 8fbff12539ff..c1fdc8a414b3 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -810,13 +810,13 @@ class ImportDeletionsTests(unittest.TestCase):
         semanage.semanage_set_reload(self.sh, 0)
         self.assertEqual(self.do_import(OPT, self.specs), [["/srv(/.*)?", "/opt(/.*)?"]])
 
-    def test_noreload_while_loads_are_refused(self):
-        # Every load of a policy is refused, as it is once
-        # secure_mode_policyload is set. A commit fails, and the policy of
-        # before cannot be loaded again either: libsemanage leaves that to
-        # the next transaction, which undoes the commit when it begins. A
-        # transaction of semanage -N loads no policy for that either: it
-        # does not try, and it is made.
+    def refuse_every_load(self):
+        # Every load of a policy is refused from here on, as it is once
+        # secure_mode_policyload is set, and the test store is the one
+        # whose policy is loaded. Returns a function that counts the loads
+        # that were tried, and one that has a commit fail: the policy of
+        # before cannot be loaded again either, and libsemanage leaves that
+        # to the next transaction, which undoes the commit when it begins.
         loader = os.path.join(self.root, "load.sh")
         with open(loader) as f:
             saved = f.read()
@@ -842,17 +842,27 @@ class ImportDeletionsTests(unittest.TestCase):
             self.addCleanup(selinux.selinux_set_policy_root, system)
         installed = os.path.join(self.root, "etc", "selinux", STORE)
         self.assertEqual(selinux.selinux_set_policy_root(installed), 0)
-        semanage.semanage_set_reload(self.sh, 1)
         self.addCleanup(semanage.semanage_set_reload, self.sh, 0)
         record = os.path.join(installed, ".semanage-prev", "record")
 
-        # without -N
-        with mock.patch.object(sys, "stderr", io.StringIO()), \
-                mock.patch.object(seobject, "semanage_set_reload", lambda sh, load: None), \
-                self.assertRaises((ValueError, OSError)):
-            self.do_import(SRV, self.specs)
-        self.assertFalse(seobject.semanageRecords.transaction)
-        self.assertTrue(os.path.exists(record))
+        def fail_a_commit():
+            # without -N
+            semanage.semanage_set_reload(self.sh, 1)
+            with mock.patch.object(sys, "stderr", io.StringIO()), \
+                    mock.patch.object(seobject, "semanage_set_reload", lambda sh, load: None), \
+                    self.assertRaises((ValueError, OSError)):
+                self.do_import(SRV, self.specs)
+            self.assertFalse(seobject.semanageRecords.transaction)
+            self.assertTrue(os.path.exists(record))
+            return record
+
+        return loads, fail_a_commit
+
+    def test_noreload_while_loads_are_refused(self):
+        # A transaction of semanage -N loads no policy to undo a commit
+        # that has failed: it does not try, and it is made.
+        loads, fail_a_commit = self.refuse_every_load()
+        record = fail_a_commit()
 
         # with -N
         tried = loads()
@@ -860,6 +870,39 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertFalse(os.path.exists(record))
         self.assertEqual(loads(), tried)
 
+    def test_noreload_of_modules_while_loads_are_refused(self):
+        # The same for semanage module -N and semanage permissive -N that
+        # are not part of an import. libsemanage begins the transaction by
+        # itself for a change to the modules, and loads the policy of
+        # before then, unless the command has begun it without the reload.
+        loads, fail_a_commit = self.refuse_every_load()
+        extra = os.path.join(self.root, "test_extra.cil")
+        with open(extra, "w") as f:
+            f.write("(type test_extra_t)\n")
+        self.addCleanup(os.unlink, extra)
+
+        def names():
+            return [module[0] for module in seobject.moduleRecords().get_all()]
+
+        for change, look, expected in (
+                (lambda: seobject.moduleRecords().set_enabled(MODULE, False),
+                 self.disabled, [MODULE]),
+                (lambda: seobject.permissiveRecords().add("test_t"),
+                 seobject.permissiveRecords().get_all, ["test_t"]),
+                (lambda: seobject.permissiveRecords().delete("test_t"),
+                 seobject.permissiveRecords().get_all, []),
+                (lambda: seobject.moduleRecords().add(extra, 400),
+                 names, ["base", "test_extra", MODULE]),
+                (lambda: seobject.moduleRecords().delete("test_extra", 400),
+                 names, ["base", MODULE])):
+            record = fail_a_commit()
+            tried = loads()
+            change()
+            self.assertFalse(os.path.exists(record))
+            self.assertEqual(loads(), tried)
+            self.assertEqual(look(), expected)
+            self.assertEqual(self.specs(), [])
+
     def test_restoring_cannot_start(self):
         # The transaction that puts back cannot begin: the import still
         # ends with its own failure, and says what was not done.
-- 
2.56.1

