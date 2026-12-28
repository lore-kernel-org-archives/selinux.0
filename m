Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492097;
	b=c1JoFqBfmp7nNF0SRBJ0J8KAkrfj1RcW5X7Z+sKisESC+8g+ZTYmK3v92EBSCytJF79R
	 bgYCtAJnB/+lpky8ONs/utfWhNC36falD3uomqD7hFUuBFMYK9uVNXN5pRv+9YXw4oGZM
	 8M8wgFh1V42eSevc+HqCT2qFPVZnrmJIP6aA9x59qr20ukJDLdxm5OlPSthlJyEPNmG9K
	 +uulAPpBjk5vrt0MHDbJ1RL3fI9j9w8ik69I1goBa+imzL1PFjizTtiQCWDLPXFKI4S5t
	 jx1FYZsCHGnbTA1ScZdvAOA/UyoK3SG/7Mgctd8TIC3qUcfsQr054spHL5aawoX5eRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QPrp6QC06xLcxRobnKAPOzRrPQLEiMfjeFH1THtgfJM=;
	b=v+cXrtcxREkn07MWmwV/h9z7w6vIjt1wrJ7xTC9vQsBs4b195SisVrR8CWSPrOnmZHcP
	 6rp54LJbQmbEU5BwIIZGPNdMgg7PJFer4ouHn9eYQbtggzQu1yDt6QCTh+SCFqXzSdFqL
	 BjHixiUwWFgFv17XQit01hScs0nwWxjdj3AvjreC9fH8o/Wc08iMQAze5DWyberge2Tr5
	 ftvODaPBNMwlZlzWgobt7YLDrEaoOfTskuRQBS1RdNJ+Ltqjuk0qm+RFAxHxAs4vaVnFU
	 v0rn8nQP8xklexLN2g178xfl7ZLsbDgv1WVsakC2fVfLshiM83TegKpBENdIzOAoykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A4R/TugU";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C74606A686
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C74606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A4R/TugU
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-95284f2cf2aso575139785a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492096; x=1799096896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPrp6QC06xLcxRobnKAPOzRrPQLEiMfjeFH1THtgfJM=;
        b=A4R/TugUNyFpugLB1Afb1coF9sueR4WDjgZDKzexSYiU42cwOSJjFqIJTVOv2e0cdh
         8VkE3pUVfhOLaZhb2wY/r+8AdpOJFe0hYzpsVh/1SfkzqLtG654lTgE47Qvqw0Liyy0/
         9sr6+WU4R/ZF2kdNqdJBSTjB0KlREyYIoqUwzFKdlokNCiaWfHuf8eBAqjD/D+WTdO8c
         /vfm/tzdQxsqmU2yiepAJ0rckAg7M295yKULZX4IU6f8wn0YYAoI0TzK1MuOj9cr4Avn
         91Zllwqp2JdkHJ+4OMA6iJGMMBbZ2iS+7cRdrdKoWz7p1H/rCkn9aZAvSSoE80zJyHUS
         8Pag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492096; x=1799096896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPrp6QC06xLcxRobnKAPOzRrPQLEiMfjeFH1THtgfJM=;
        b=LhlYtGfcx4qx4Qg0poNqc9CjiYQIRBMfMIbmmbe8/p4614oV3oGfg2C7kQPfLnYFlz
         ZdKGa1Z9z78Fiie3Yr5sU7rAf1L3LcrHz/lBsNOcFj+a3TMzNiTKoDEYCE7W9yh8PfIN
         9+qOywSLWZ40cwhDJGIZR79Z6NzQwPV5y1lrk1VT6280zNYsU4tE4GIFGnvD7E68I0IF
         giMviuewoP0elX0R2cSx8RukZQOL3h2rmEWcJRrt0vUuRFQ2szY0mJ5r30fVUB5fwMju
         +9CrvvG5wEela/OqPBRO7+TD2zQYkWoj6BZgFuookomjDnh02SRVLFAG2EDC2hplKk/H
         un2A==
X-Gm-Message-State: AB4q+uHDj7nSod//P2itafBd3L7AgT4EOfURGSvt1JhvpTj9DbM+LWul
	g7akl1gnmQOGKzZz6pitq7S38zZzM3DnUEGPk99j8AdXONUx6rZWOiqXwvgh+2ro
X-Gm-Gg: AZFdTZc0PnALaJt3UyYjJUC92TfmqEdr+oWsXsStGpkbHh1cbBQtgfS4cS4FnzbQTaA
	sgwv+t2SCJcL8Moel0N9rhKuCe0mmOD2J5S8VSgBP7UPoRMlnPrl3VNUMwep5BKN+PnaFZ3BJ/1
	KRj6lgqbWqSJFc41UXrWDtczt5+5zg5JQ5jVhF/e7nham7IrkAhTA9SJs1pBJiiTWlMDy1WnTzL
	IurxnkSsBgOxQG3J/Poay/NpJRv4HzPHLLcKsK1Uaw+4ZdzM/7KRh9jDi/uFfxwqwi12WEs8ivq
	55Ur2c0T2EVrkQjM81keL7cV2CuPHgL99TLVxs9OqRGATjEHObMkTx+Xn78v0HH8YRZI7EyjXoQ
	OkxJX45Fk6Sk3hO2ZKNoe2Wi2uzgvVpqFu3z54yPhCzbMmm8gaX4osoeS0GtE8yta2EdcfztLox
	3e+nL0tzKvsh0Wl4E+NW/TlVgxCmEypWw2IoZtiVj7FfaG3QSSxJ3sV9DgHuFVvI5k0SMYkyzL3
	2hF0UHqQQB0BZJcOL/gw4RJuSWgXM0VKEoAne4r2jZQUVs7qdCBdLJn6JZLeB9V8Y76yD4O97cw
	GdCjAcbfiEb4MTdnA8jnjTyv+baL4lBH+pNHzLmaxuGZ/sj8GyRaa1IihFBh+Bb0KwYwyWpVzVg
	iiLOzSsCvHAv1sqlWHotvtIhEedX8J98IPSResaOmcXyPKL5yFJ3g6boSNhzuHKeNpB6wwTH3cn
	YsbybcE/8t1OQHNEwpkoGXmqH9OWlps9UV0vwoH4H+5wh+7aeM84+4illRn1T5WB/sDNaZBVizM
	srveJYOJ49BFcp3Ixo=
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3678350985a.4.1798492095900;
        Mon, 28 Dec 2026 13:08:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 110/423] semanage: modify the local record when there is one
Date: Mon, 28 Dec 2026 16:01:01 -0500
Message-ID: <20261228210648.3758819-110-stephen.smalley.work@gmail.com>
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

To modify a record, semanage reads the record that the policy has,
changes what the options name and stores the result as the local
record.  The local record, which is the one in effect, is only read
for a file context that the policy does not have.  What was set
locally before and is not named again is lost:

- For a file context rule that the policy has as well, the range and
  the SELinux user of the local rule are replaced with the ones of the
  policy:

    # semanage fcontext -a -t tenant_t -r s0:c1 '/srv/tenants(/.*)?'
    # semanage fcontext -m -t archive_t '/srv/tenants(/.*)?'

  leaves archive_t with the range of the policy's rule.
- For the other records the committed local records are part of what
  is read, so separate commands work, but the second of two changes to
  a login, user, port, ibpkey, ibendport, node or interface record in
  one transaction, as made by "semanage import", starts from the record
  as it was before the first one:

    user -m -R 'staff_r' test_u
    user -m -r s0 test_u

  leaves test_u with the roles that the first line took away.
- A record that an import adds cannot be modified by a later line of
  the same import: it "is not defined".

Read the local record when there is one, and the record of the policy
otherwise.  For a file context rule whose local record is <<none>>,
which has no context to keep, the rule of the policy is still what is
modified, as before.

Reference: ANT-2026-S1N0IDAF
Fixes: 7238ad32a317 ("python: Do not query the local database if the fcontext is non-local")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/seobject.py              | 118 +++++++++++++++++------
 python/semanage/test-import-deletions.py |  98 ++++++++++++++++++-
 2 files changed, 186 insertions(+), 30 deletions(-)

diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 96f59969dc9b..269f611cd905 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -632,10 +632,18 @@ class loginRecords(semanageRecords):
         (rc, exists) = semanage_seuser_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if login mapping for %s is defined") % name)
-        if not exists:
+        (rc, exists_local) = semanage_seuser_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if login mapping for %s is defined") % name)
+        if not exists and not exists_local:
             raise ValueError(_("Login mapping for %s is not defined") % name)
 
-        (rc, u) = semanage_seuser_query(self.sh, k)
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.
+        if exists_local:
+            (rc, u) = semanage_seuser_query_local(self.sh, k)
+        else:
+            (rc, u) = semanage_seuser_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query seuser for %s") % name)
 
@@ -889,10 +897,18 @@ class seluserRecords(semanageRecords):
         (rc, exists) = semanage_user_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if SELinux user %s is defined") % name)
-        if not exists:
+        (rc, exists_local) = semanage_user_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if SELinux user %s is defined") % name)
+        if not exists and not exists_local:
             raise ValueError(_("SELinux user %s is not defined") % name)
 
-        (rc, u) = semanage_user_query(self.sh, k)
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.
+        if exists_local:
+            (rc, u) = semanage_user_query_local(self.sh, k)
+        else:
+            (rc, u) = semanage_user_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query user for %s") % name)
 
@@ -1183,10 +1199,18 @@ class portRecords(semanageRecords):
         (rc, exists) = semanage_port_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if port {proto}/{port} is defined").format(proto=proto, port=port))
-        if not exists:
+        (rc, exists_local) = semanage_port_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if port {proto}/{port} is defined").format(proto=proto, port=port))
+        if not exists and not exists_local:
             raise ValueError(_("Port {proto}/{port} is not defined").format(proto=proto, port=port))
 
-        (rc, p) = semanage_port_query(self.sh, k)
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.
+        if exists_local:
+            (rc, p) = semanage_port_query_local(self.sh, k)
+        else:
+            (rc, p) = semanage_port_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query port {proto}/{port}").format(proto=proto, port=port))
 
@@ -1465,10 +1489,18 @@ class ibpkeyRecords(semanageRecords):
         (rc, exists) = semanage_ibpkey_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if ibpkey {subnet_prefix}/{pkey} is defined").format(subnet_prefix=subnet_prefix, pkey=pkey))
-        if not exists:
+        (rc, exists_local) = semanage_ibpkey_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if ibpkey {subnet_prefix}/{pkey} is defined").format(subnet_prefix=subnet_prefix, pkey=pkey))
+        if not exists and not exists_local:
             raise ValueError(_("ibpkey {subnet_prefix}/{pkey} is not defined").format(subnet_prefix=subnet_prefix, pkey=pkey))
 
-        (rc, p) = semanage_ibpkey_query(self.sh, k)
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.
+        if exists_local:
+            (rc, p) = semanage_ibpkey_query_local(self.sh, k)
+        else:
+            (rc, p) = semanage_ibpkey_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query ibpkey {subnet_prefix}/{pkey}").format(subnet_prefix=subnet_prefix, pkey=pkey))
 
@@ -1727,10 +1759,18 @@ class ibendportRecords(semanageRecords):
         (rc, exists) = semanage_ibendport_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if ibendport {ibdev_name}/{ibendport} is defined").format(ibdev_name=ibdev_name, ibendport=ibendport))
-        if not exists:
+        (rc, exists_local) = semanage_ibendport_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if ibendport {ibdev_name}/{ibendport} is defined").format(ibdev_name=ibdev_name, ibendport=ibendport))
+        if not exists and not exists_local:
             raise ValueError(_("ibendport {ibdev_name}/{ibendport} is not defined").format(ibdev_name=ibdev_name, ibendport=ibendport))
 
-        (rc, p) = semanage_ibendport_query(self.sh, k)
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.
+        if exists_local:
+            (rc, p) = semanage_ibendport_query_local(self.sh, k)
+        else:
+            (rc, p) = semanage_ibendport_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query ibendport {ibdev_name}/{ibendport}").format(ibdev_name=ibdev_name, ibendport=ibendport))
 
@@ -2017,10 +2057,18 @@ class nodeRecords(semanageRecords):
         (rc, exists) = semanage_node_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if addr %s is defined") % addr)
-        if not exists:
+        (rc, exists_local) = semanage_node_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if addr %s is defined") % addr)
+        if not exists and not exists_local:
             raise ValueError(_("Addr %s is not defined") % addr)
 
-        (rc, node) = semanage_node_query(self.sh, k)
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.
+        if exists_local:
+            (rc, node) = semanage_node_query_local(self.sh, k)
+        else:
+            (rc, node) = semanage_node_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query addr %s") % addr)
 
@@ -2228,10 +2276,18 @@ class interfaceRecords(semanageRecords):
         (rc, exists) = semanage_iface_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if interface %s is defined") % interface)
-        if not exists:
+        (rc, exists_local) = semanage_iface_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if interface %s is defined") % interface)
+        if not exists and not exists_local:
             raise ValueError(_("Interface %s is not defined") % interface)
 
-        (rc, iface) = semanage_iface_query(self.sh, k)
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.
+        if exists_local:
+            (rc, iface) = semanage_iface_query_local(self.sh, k)
+        else:
+            (rc, iface) = semanage_iface_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query interface %s") % interface)
 
@@ -2570,21 +2626,27 @@ class fcontextRecords(semanageRecords):
         (rc, exists) = semanage_fcontext_exists(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not check if file context for %s is defined") % target)
-        if exists:
-            try:
-                (rc, fcontext) = semanage_fcontext_query(self.sh, k)
-            except OSError:
-                raise ValueError(_("Could not query file context for %s") % target)
-        else:
-            (rc, exists) = semanage_fcontext_exists_local(self.sh, k)
-            if rc < 0:
-                raise ValueError(_("Could not check if file context for %s is defined") % target)
-            if not exists:
-                raise ValueError(_("File context for %s is not defined") % target)
-            try:
+        (rc, exists_local) = semanage_fcontext_exists_local(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if file context for %s is defined") % target)
+        if not exists and not exists_local:
+            raise ValueError(_("File context for %s is not defined") % target)
+
+        # The local record is the one in effect, and the only one that has
+        # what was changed earlier in this transaction.  Start from the one
+        # of the policy only if there is no local one, or if the local one
+        # is <<none>> and so has no context to keep.
+        try:
+            fcontext = None
+            if exists_local:
                 (rc, fcontext) = semanage_fcontext_query_local(self.sh, k)
-            except OSError:
-                raise ValueError(_("Could not query file context for %s") % target)
+                if exists and semanage_fcontext_get_con(fcontext) is None:
+                    semanage_fcontext_free(fcontext)
+                    fcontext = None
+            if fcontext is None:
+                (rc, fcontext) = semanage_fcontext_query(self.sh, k)
+        except OSError:
+            raise ValueError(_("Could not query file context for %s") % target)
 
         if setype != "<<none>>":
             con = semanage_fcontext_get_con(fcontext)
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index a8a8cae4a39f..8a1615955504 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -60,13 +60,18 @@ BASE_CIL = b"""
 (sidorder (security))
 (sensitivity s0)
 (sensitivityorder (s0))
+(category c0)
+(categoryorder (c0))
+(sensitivitycategory s0 (c0))
 (user system_u)
 (userrole system_u object_r)
 (userlevel system_u (s0))
-(userrange system_u ((s0) (s0)))
+(userrange system_u ((s0) (s0 (c0))))
 (role object_r)
 (role user_r)
+(role staff_r)
 (roletype user_r test_t)
+(roletype staff_r test_t)
 (roletype object_r test_t)
 (roletype object_r test_data_t)
 (type test_t)
@@ -75,6 +80,7 @@ BASE_CIL = b"""
 (class test_class (test_perm))
 (classorder (test_class))
 (allow test_t self (test_class (test_perm)))
+(filecon "/srv/tenants(/.*)?" any (system_u object_r test_t ((s0 (c0)) (s0 (c0)))))
 """
 
 MODULE_CIL = b"""
@@ -172,7 +178,10 @@ class ImportDeletionsTests(unittest.TestCase):
                 (seobject.sepolicy, "ATTRIBUTE", "attribute"),
                 (seobject.sepolicy, "info", lambda setype, name: iter(types_of)),
                 (seobject.sepolicy, "get_real_type_name", lambda name: name),
-                (seobject.sepolicy, "get_all_roles", lambda: ["user_r"]),
+                (seobject.sepolicy, "get_all_roles", lambda: ["user_r", "staff_r"]),
+                (seobject, "TypeQuery", mock.Mock(side_effect=OSError)),
+                (seobject.ibpkeyRecords, "valid_types", ["test_t", "test_data_t"]),
+                (seobject.ibendportRecords, "valid_types", ["test_t", "test_data_t"]),
                 (seobject.selinux, "selinux_file_context_subs_path",
                  lambda: os.path.join(subs, "file_contexts.subs")),
                 (seobject.selinux, "selinux_file_context_subs_dist_path",
@@ -352,6 +361,91 @@ class ImportDeletionsTests(unittest.TestCase):
         seen = self.do_import(OPT + "fcontext --delete -f a '/opt(/.*)?'\n", self.specs)
         self.assertEqual(seen, [["/srv(/.*)?"], ["/srv(/.*)?", "/opt(/.*)?"]])
 
+    def fcontext(self, *arguments):
+        # Run "semanage fcontext" with these arguments
+        args = command.createCommandParser().parse_args(("fcontext", "-N") + arguments)
+        with mock.patch.object(sys, "stdout", io.StringIO()), \
+                mock.patch.object(sys, "stderr", io.StringIO()):
+            args.func(args)
+
+    def customized(self):
+        # The local records of the kinds that are modified below, as
+        # "semanage export" writes them
+        return {kind: records().customized() for kind, records in (
+            ("login", seobject.loginRecords), ("user", seobject.seluserRecords),
+            ("port", seobject.portRecords), ("ibpkey", seobject.ibpkeyRecords),
+            ("ibendport", seobject.ibendportRecords), ("node", seobject.nodeRecords),
+            ("interface", seobject.interfaceRecords), ("fcontext", seobject.fcontextRecords))}
+
+    def test_modify_twice(self):
+        # Two changes of one record in one import: the second one is made
+        # to the record as the first one left it, not as it was before.
+        self.do_import(
+            "user -a -L s0 -r s0-s0:c0 -R 'user_r staff_r' test_u\n"
+            "login -a -s system_u -r 's0-s0:c0' alice\n"
+            "port -a -t test_t -r 's0' -p tcp 8089\n"
+            "ibpkey -a -t test_t -r 's0' -x fe80:: 0x10\n"
+            "ibendport -a -t test_t -r 's0' -z mlx5_0 2\n"
+            "node -a -M 255.255.255.0 -p ipv4 -t test_t -r 's0' 10.0.0.0\n"
+            "interface -a -t test_t -r 's0' eth9\n"
+            "fcontext -a -f a -t test_t -r 's0' '/opt(/.*)?'\n", lambda: None)
+        self.do_import(
+            "user -m -R 'staff_r' test_u\n"
+            "user -m -r s0 test_u\n"
+            "login -m -s test_u alice\n"
+            "login -m -r 's0' alice\n"
+            "port -m -t test_data_t -p tcp 8089\n"
+            "port -m -t test_data_t -r 's0:c0' -p tcp 8089\n"
+            "ibpkey -m -t test_data_t -x fe80:: 0x10\n"
+            "ibpkey -m -t test_data_t -r 's0:c0' -x fe80:: 0x10\n"
+            "ibendport -m -t test_data_t -z mlx5_0 2\n"
+            "ibendport -m -t test_data_t -r 's0:c0' -z mlx5_0 2\n"
+            "node -m -M 255.255.255.0 -p ipv4 -t test_data_t 10.0.0.0\n"
+            "node -m -M 255.255.255.0 -p ipv4 -t test_data_t -r 's0:c0' 10.0.0.0\n"
+            "interface -m -t test_t -r 's0:c0' eth9\n"
+            "interface -m -t test_data_t eth9\n"
+            "fcontext -m -f a -t test_t -r 's0:c0' '/opt(/.*)?'\n"
+            "fcontext -m -f a -t test_data_t '/opt(/.*)?'\n", lambda: None)
+        self.assertEqual(self.customized(), {
+            "user": ["-a -L s0 -r s0 -R 'staff_r' test_u"],
+            "login": ["-a -s test_u -r 's0' alice"],
+            "port": ["-a -t test_data_t -r 's0:c0' -p tcp 8089"],
+            "ibpkey": ["-a -t test_data_t -r 's0:c0' -x fe80:: 16"],
+            "ibendport": ["-a -t test_data_t -r 's0:c0' -z mlx5_0 2"],
+            "node": ["-a -M 255.255.255.0 -p ipv4 -t test_data_t -r 's0:c0' 10.0.0.0"],
+            "interface": ["-a -t test_data_t -r 's0:c0' eth9"],
+            "fcontext": ["-a -f a -t test_data_t -r 's0:c0' '/opt(/.*)?'"]})
+
+    def test_add_and_modify(self):
+        # A record that is added by an import can be modified by it
+        self.do_import(
+            "port -a -t test_t -r 's0' -p tcp 8090\n"
+            "port -m -t test_t -r 's0:c0' -p tcp 8090\n", lambda: None)
+        self.assertEqual(seobject.portRecords().customized(),
+                         ["-a -t test_t -r 's0:c0' -p tcp 8090"])
+
+    def test_modify_fcontext_of_policy(self):
+        # The policy has a rule for this path, with the range s0:c0. A
+        # local rule for it keeps what is not modified ...
+        tenants = "/srv/tenants(/.*)?"
+        local = seobject.fcontextRecords().customized
+        self.fcontext("-a", "-f", "a", "-t", "test_t", "-r", "s0", tenants)
+        self.assertEqual(local(), ["-a -f a -t test_t -r 's0' '%s'" % tenants])
+        self.fcontext("-m", "-f", "a", "-t", "test_data_t", tenants)
+        self.assertEqual(local(), ["-a -f a -t test_data_t -r 's0' '%s'" % tenants])
+
+        # ... also when it is modified twice by one import
+        self.do_import(
+            "fcontext -m -f a -t test_t -r 's0-s0:c0' '%s'\n"
+            "fcontext -m -f a -t test_data_t '%s'\n" % (tenants, tenants), lambda: None)
+        self.assertEqual(local(), ["-a -f a -t test_data_t -r 's0-s0:c0' '%s'" % tenants])
+
+        # Without a local rule the one of the policy is modified
+        self.fcontext("-d", "-f", "a", tenants)
+        self.assertEqual(local(), [])
+        self.fcontext("-m", "-f", "a", "-t", "test_data_t", tenants)
+        self.assertEqual(local(), ["-a -f a -t test_data_t -r 's0:c0' '%s'" % tenants])
+
     def test_deleteall(self):
         self.assertEqual(self.do_import(SRV, self.specs), [["/srv(/.*)?"]])
         seen = self.do_import(OPT + "fcontext -D\n", self.specs)
-- 
2.56.1

