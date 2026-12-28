Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492187;
	b=GPI5Myxy5nY24ew+mIkHEQ/nfIk266p+7lKPWNp7PsnPVrJyZ79uZhCSrQp7iAQ0T4me
	 qLYoQnkMC0oMTAq1IB68+AywgNThZJPBho3hou6SyxU4XEt6Wyfb3TA22BBKWiXPuybpX
	 NTmbKmEVveBG/6c7fiVZr0JOw5Kb9Z7E9zPIsUhYMTXqLCMkC/5RuleDXCteUe0gnUd2C
	 kHdYykMRqEy4DgCAfEtUTliOg98JmAt8B7HJ4e6iiKCdxTSNpv1JRLHFkdUOZwanAoFFk
	 TttHOWfoH4gccuWJDbrXyLVZRh2vPBPd8KBef2XP1ltgQE8TygpBOgb+GLnpWs0rFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yihD4/HR+WevkRyVP6ZdrEvqShbZmPZrrsLaiTfZ2YM=;
	b=ZInWFDR7TU39la2cXpYzZf9922hqZMC8M40F8pkq0DJjSU3BLIs2V5Z0vvy8VTou89w6
	 IB9X19ppujzA1fLeedQnI+t3EoK6I8sniu3d0OG6Yhk+Obeer+EvRVOam9z7YtoYN7xss
	 JPtT2ee/Z1iYSP5UVg4tqOiCRyI4sWI2yEallyoNXFR4YJw0ZEUSUyrav1gV8ZQcT6BrN
	 oT9t90iMijvM7DMdZkDK67fSaodSWhS+Fgw63CcqokvyAOo8wZvq4CHmMfGPjKKlMoffY
	 4y/TxrUCY8zUuXNwzQER29gL3YXfJ8+fqZlOH4Clf+94NKGyBGP5AEJFlNo2BGDzolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtbpbwxK;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FD2606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FD2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtbpbwxK
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94f7bb4890dso930544385a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492186; x=1799096986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yihD4/HR+WevkRyVP6ZdrEvqShbZmPZrrsLaiTfZ2YM=;
        b=xtbpbwxKvSfZn6ws9V9jqMyU4AGhRNc++PyDBKwvyPeknxergkM1ESdwbx7aa6soSV
         D54dd92zYKi9Z2vYAie1eQuGej41jQIodvk5WTzy5liQ03N4Rw0A8nl/VhDW0SJdH/aX
         b8TWErd8H7amOqhar7Nzp97K+jhbpzs6A84fCspXNjQi8o2RD2i+WTvNHeSG4d8TDI6Q
         MnCUTAc/y+lLn+b2Pfnx0/Z6s2Irc2Y3ut4V/SCr4O5ys6Kx8Ru39813mMLtKwKDKF4S
         5IYG4dD25lKA1NmR08TA/2XvsGaagdHkrRSPbKXyQJNLxZG6lnbxMbRAenupt3BTzRJm
         vQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492186; x=1799096986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yihD4/HR+WevkRyVP6ZdrEvqShbZmPZrrsLaiTfZ2YM=;
        b=J771aIDG93vNfpb1kMfxsefzcmpFDID7ATn1DPd53HqIoskN1Kb0AoU6KRJfKo1H8v
         yLcvH/vCu5v6toDbTTbYz7S6tL58qElOHi/LFcYUyPqaYUgt6pjGkvUG1E9vqW91564k
         HIYMkOsZlWmzA4OqlgIqlfJBvXp5IEGrqBzWaiHaHh/qG/aLuabqb/i3kRk/ltaHHbwn
         RrozVW7z1+NkSRfgdp2O6AKs5+i/RaFizm2jB1s1kWd97b4mJcWNJvX61acDKkyLJbZb
         Kw+tW57Jj2RCESd6gOxHYcCbDadGbX5ME8t3hqxnQifkjGEIz+yhgD0dLzi0nNtxVGTP
         12RQ==
X-Gm-Message-State: AB4q+uFiZudSCfRpHWkvQWV1OUDN3gfQtIYh8HXk9Ir0bWXYZoV35+7h
	k+NrM3vMPiyRbLUJMGhF1OWSFCEOAnnrHcoJqr75Xpk0JvVetATd0sZKVnUqYBZi
X-Gm-Gg: AZFdTZf2VnX8z/9vCuAs5vr1PxVteJcTKl8ZU43+VULoxpa1or52KFtf8ArtSaOB0NV
	HJ6Iw2VNcbQR7uEC5Ce9YoK8WZXMsl2k4wgH7vvt6HT4ZmvYNlkhq1yoZPZfs5TeViZ+pNq4END
	d9CSXfoh+TRob7cAjSu17Hk7AdiM2MAbo5SO9AqGW1yQ7174dLayU/zyWoUMbXU5Py1g4tSRiJ+
	R9Prm9ETGLh6wyl30SrN5zLwSbtHN3mylwGqzgX7X0DU4H99NaeisL/oXK0KnW89o1xKQl6bcs8
	g6xsP10vL3WggNZ3BM1ul/9vR46IVqharQU9XZfJgLH9EfxppijJwMi4iszS01tE49lV8tER0ts
	ckw1y5yMT9Jd4nmRMZ5KI683P0ZAonFGu07UnZkeYmo8Xuxee9k/nH+/bLKbb6kLkmGF8RuLS2h
	70lrUsBnpC01uusR5A8KCMiF3wcNb/ajIHG+JQXvtj8pj8nfLQBNu3lRVc9Rv8UlENhhWvF89Qh
	ngYryR/oDwcFPMbgculu3Xt6BtNjCaB5BzaKeikdUeHjTF81wtzjado7gC45Q/6t9JadWv7z8I1
	Tol+YLOgXuqbEDGzd/ChSPGYdAvCO8i41zLhACyNmcSOMXNSEelwhgnVnl48X9gQsgfJjqj8/xV
	GJcguBXB5o8sIKzOb0neQFXb7fl73FT4w8Q23Kf4aZ8bM8B3Ue4lcFFrNPhNho7PAAR+7GwKVYM
	mYOK3Aw08CRGfSL/0Tbemk1cl3CkCefjK2gGVjt9K/npwRVDsCuEopoH1VFthuVUbgGyqL
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr3714370885a.61.1798492186374;
        Mon, 28 Dec 2026 13:09:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 265/423] sepolicy: gui: know every kind of record when no module is disabled
Date: Mon, 28 Dec 2026 16:03:36 -0500
Message-ID: <20261228210648.3758819-265-stephen.smalley.work@gmail.com>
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

sepolicy gui keeps the local customizations by kind of record, and adds
the kinds that have none as empty ones at the end of
previously_modified_initialize().  It returns before that when the
export has no module record, which is the case unless a module is
disabled.  The kinds without a customization are then missing, and the
"Modified" filter of a page and its Delete window, which look up the
kind of the page, fail with KeyError.

Add the missing kinds before the modules are looked at.

Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/gui.py              | 12 ++++++------
 python/sepolicy/tests/test_gui_customized.py | 18 +++++++++++++++++-
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index f3eabd33cf68..f8915368348d 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -1116,16 +1116,16 @@ class SELinuxGui():
             if rec[0] == "module":
                 self.cust_dict["module"][rec[-1]] = {"enabled": rec[2] != "-d"}
 
-        if "module" not in self.cust_dict:
-            return
-        for semodule, button in [("unconfined", self.disable_unconfined_button), ("permissivedomains", self.disable_permissive_button)]:
-            if semodule in self.cust_dict["module"]:
-                button.set_active(self.cust_dict["module"][semodule]["enabled"])
-
+        # The pages look up every kind of record, also those that have no
+        # local customization
         for i in keys:
             if i not in self.cust_dict:
                 self.cust_dict.update({i: {}})
 
+        for semodule, button in [("unconfined", self.disable_unconfined_button), ("permissivedomains", self.disable_permissive_button)]:
+            if semodule in self.cust_dict["module"]:
+                button.set_active(self.cust_dict["module"][semodule]["enabled"])
+
     def executable_files_initialize(self, application):
         self.entrypoints = sepolicy.get_entrypoints(application)
         for exe in self.entrypoints.keys():
diff --git a/python/sepolicy/tests/test_gui_customized.py b/python/sepolicy/tests/test_gui_customized.py
index ad7732485902..19b7eb880332 100644
--- a/python/sepolicy/tests/test_gui_customized.py
+++ b/python/sepolicy/tests/test_gui_customized.py
@@ -39,7 +39,8 @@ class CustomizedTests(unittest.TestCase):
     def parsed(self, record):
         # What the window keeps of this record of semanage export
         kind = record.split()[0]
-        window = types.SimpleNamespace()
+        window = types.SimpleNamespace(disable_unconfined_button=mock.Mock(),
+                                       disable_permissive_button=mock.Mock())
         gui.SELinuxGui.previously_modified_initialize(window, "%s -D\n%s\n" % (kind, record))
         return window.cust_dict[kind]
 
@@ -74,6 +75,21 @@ class CustomizedTests(unittest.TestCase):
         self.assertEqual(self.parsed("user -a -L s1 -r s0-s2 -R 'staff_r system_r' -P user web_u"),
                          {"web_u": dict(expected, role="staff_r system_r")})
 
+    def test_kinds_without_records(self):
+        # The pages and the Delete windows look up every kind of record
+        window = types.SimpleNamespace(disable_unconfined_button=mock.Mock(),
+                                       disable_permissive_button=mock.Mock())
+        export = "".join("%s -D\n" % kind for kind in
+                         ("boolean", "login", "interface", "user", "port", "node", "fcontext", "module"))
+        gui.SELinuxGui.previously_modified_initialize(window, export + "login -a -s staff_u root\n")
+        self.assertEqual(window.cust_dict["login"], {"root": {"seuser": "staff_u"}})
+        for kind in ("boolean", "fcontext", "fcontext-equiv", "port", "user", "module", "node", "interface"):
+            self.assertEqual(window.cust_dict.get(kind), {}, kind)
+        window.disable_unconfined_button.set_active.assert_not_called()
+
+        gui.SELinuxGui.previously_modified_initialize(window, export)
+        self.assertEqual(window.cust_dict["login"], {})
+
     def test_other_records(self):
         # These are read as before
         self.assertEqual(self.parsed("boolean -m -1 httpd_can_sendmail"),
-- 
2.56.1

