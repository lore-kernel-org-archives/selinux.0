Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492146;
	b=dnDlvK6QyvJnHeuDoWQ9buD2sBOlli0HOuwPn1TC6VqCoPIm5qYzLwupQlyTGCiimWUN
	 wEwyOUn3R8I7WnOKZoI9GwsOjqpbfR2AMUcshrsOthzD591O/aeCh3Nov2BC2axPqv6zG
	 qec2cB/LhfMs2zFGZrqugVOvoMhL1MrFXuZxRG7uwB/6qgUvpmGwYjb+ptSn/YkNXM9ez
	 yJ/Lcc6z5kjwfpUsjVvqm/ys6BC3v4SYfG1iXnvjXysVLBjNnp2tP4KUr9vhYu66hE2fl
	 T01Y2t+oF1U4WHUwnIrP2aqrjBN2z3Qm6eT/F4hMYsPXv0whghPT2ZNmJouu/R05J+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OnuB0YQtHAWzexZ7J1OmxrdjVBfYSLpZkwObd0NXAvE=;
	b=hT13PQJkyMfdlaBer/0oRg/hzEqOBKBx5rFcVVG0HEg0py6wvxmJg5MFsFHn8uhw5ARh
	 PxkVANEwRjZ7EO0Dxx+dJZ4jBetdpEYV2TB0J95T5yUxEEOz7xT2b6dSprRw5gJ+E0Gyo
	 8UdeulkDXQ3m3mE//ETJD8LvWtW0MWZoByxqCpBGgZKElA1JfD68ScDAlRXeoKscB4DJN
	 0SDNe2nWc6eFcIWTBg7fRWKMfwUkeazxWuXwokfzdDT2gBF0d0iRAaqZc1OaZqYI4C9Y1
	 hWZrzlMldp9fej3dvCMO1RdLhc1kzD3MnI01b86yA57jf/KIR6DsSSAdYpnqCWNjenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNkNyU1H;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28501606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28501606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNkNyU1H
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c71ef500aso457406185a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492145; x=1799096945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnuB0YQtHAWzexZ7J1OmxrdjVBfYSLpZkwObd0NXAvE=;
        b=PNkNyU1HNoD+8h6Zb7plQsDZukZ1J/3LtsVbRAm7A0AP/ye0wUOf1TOKLDGEt7ImEY
         vlXYUdGAad391kRFL06S74X/eV9K0pZfG1wRHU0aUmfNn8eSCngsFByYuXf61Hm1pRyY
         QN6ugLTR33t2bvXR3nzKWfLTciOmqhynH9/bCtGkrNlyNOixYAH6c8P+l95j/5lKc5Xt
         yWVGzmyevGyPuy+I5M8ssNgErszVI26tH8xW1VkZBDSXiRWf5VTZNW5TwB2gJs1KzClv
         laOj6sKPeQNGSn4p7HDOiSTIUa2L8F6jiG3tqry/ifuIpD0//PFyG/GKzAuuuhP/ae+S
         Q7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492145; x=1799096945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OnuB0YQtHAWzexZ7J1OmxrdjVBfYSLpZkwObd0NXAvE=;
        b=RTEQBrvjy6s+zt9oftlOrePwpNfx0N1j6Xa+TExPvd/1NLpvrf8QXeBSiskzTIZAHm
         ncHjkPxoOA5EVLui7WRaPRYF4dB80kM2YCVY9p90eygKt2bKvBejQdVuu/LNweeXiZwB
         puBQ83ZZbkWlnbl1JhTS4hYNOtYK9JReM9cSfV5WUxvxwX5EFVyK1WFsQsRCQ2QpI+cI
         4VUmREQDQ4++bfni/egXMBFMZs0JgSCWLE8NWBhDQYHG1vW8lvW7QaNTIeQDqxJVai2R
         +Vfro1sVj0dLbDfrTDvtSOZvH/hSjYM93RuqzRIhHPrmeQq0wEMrq8AD/noetUwcSdp5
         T0Zw==
X-Gm-Message-State: AB4q+uGt1Y1QbulR0hHtAIyGGFodzAqJ71iuo6RSmkKaT8TiDjrhBfC/
	RwYUZ3prgIcoTFrUdSvBj0EBA87BTyISQvyz1ACLcnBGuMYBx3bBZE4XtruBeQPK
X-Gm-Gg: AZFdTZeg6dns8mWn5KgK8TsvNk/8Tvkbbda04kDecyPOo+JukZ9n+ZBEHqIQVqYy4dR
	AcOf48uBslbHE3MvSGmjrANMJwdwHBDxdWbQkBoRb1GQAonRPQBRtGqToLffLOWzYnp3ZxaK94O
	FGj2Cam+CBmxWtteLRqJofZxPX14fzyJZr5SPfOB0lBzcCZmyHmnD0EBHvEtyuhxHgmu+GwS9Gu
	3ANDlfNZCaXbuFBG/Fc4R3TMyiEaBqY5XpOtd3Tzjq0L/2lkfQWCarwOuvmtwkOfPK0Dusydt2O
	ctbfVvK4hkj6lq/klBG9EcylrV7M3MbwQYkZPDw3yUZRsKYGdFaPDWv771ahfhBpxjvxd6A0k4a
	2T6n+p4gbaHHEJJegtqmV/CWnf2khL4Jo1g5QCNPxD2+ReD/XnRAEFBEq+PDH1RQ3KuYUeQHNjI
	UYCQPQnDGuZ0bJHuLmN1QU/XfHji/ERtiXZ86s80arKddDF6xnwLMD00AQ+ftrpOvGxf2P0uL3Q
	nM1YxydhYy/VMxeTSFosXGL+oqv2SoTFP7/4ytA1Ybb2RVjqOv3WiTWOOnmutfS9N4ZepBVgCst
	2WKvZLSoYRHdv7ZB6+JIr3E8Gm153VnPYYLDKvZll8RuQ/0PipiPiC6vCF92L0RLm5/b/oTrMpP
	Ei733Vk0rndn1fkNvn9kwNw87dNGCbv8GKL7ELUHXhmZiGWDbwGZnyYrZrf11SimWr5L7kXpDYY
	sjN8e2TFd23iCWsqAh6/UGn5seamsa+/j2QGdBOlcCVYhfBSN/SaHdy3dbXl5DD+TMQ1gk
X-Received: by 2002:a05:620a:2a09:b0:956:37fa:d7ea with SMTP id af79cd13be357-95637fad848mr3736809685a.55.1798492145095;
        Mon, 28 Dec 2026 13:09:05 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:04 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 193/423] semanage: log the context that is stored when a record is added or modified
Date: Mon, 28 Dec 2026 16:02:24 -0500
Message-ID: <20261228210648.3758819-193-stephen.smalley.work@gmail.com>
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

The audit record of a change is written from the arguments of the
command and from fixed defaults, not from what is stored.  A modify
only changes what was given, so the rest is logged wrongly.  When a
port that is labeled system_u:object_r:app_port_t:s0:c1 gets another
type with

    semanage port -m -t http_port_t -p tcp 9000

it keeps its categories, and the record says

    resrc=port op=modify lport=9000 proto=6
    tcontext=system_u:object_r:http_port_t:s0

For nodes, interfaces and file contexts the range is logged as empty
when none is given, and the user and role are always logged as
system_u and object_r.  For an SELinux user, the roles and the range
of the command are logged, which are empty when they are not changed.

Log the context of the record as it is handed to the store, and the
roles and the range that the SELinux user has after the change.

Fixes: 4c5b8a956829 ("semanage: add auditing of changes in records")
Reference: ANT-2026-HBZRIKGI
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile                  |   1 +
 python/semanage/seobject.py               |  79 ++++--
 python/semanage/test-audit-records.py     | 286 ++++++++++++++++++++++
 python/semanage/test-fcontext-no-audit.py |   2 +-
 4 files changed, 345 insertions(+), 23 deletions(-)
 create mode 100755 python/semanage/test-audit-records.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index da078694b8e9..6400ccbc5c9d 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -40,6 +40,7 @@ test:
 	@$(PYTHON) test-import-deletions.py
 	@$(PYTHON) test-fcontext-no-audit.py
 	@$(PYTHON) test-port-zero.py
+	@$(PYTHON) test-audit-records.py
 	@$(PYTHON) test-semanage.py -a
 clean:
 	rm -rf __pycache__
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 6e25886cc8fb..fa83ce4d57ed 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -857,9 +857,14 @@ class seluserRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Could not add SELinux user %s") % name)
 
+        serange = semanage_user_get_mlsrange(u) or ""
+        (rc, rlist) = semanage_user_get_roles(self.sh, u)
+        if rc < 0:
+            raise ValueError(_("Could not list roles for user %s") % name)
+
         semanage_user_key_free(k)
         semanage_user_free(u)
-        self.mylog.log("seuser", sename=name, serole=",".join(roles), serange=serange)
+        self.mylog.log("seuser", sename=name, serole=",".join(rlist), serange=serange)
 
     def add(self, name, roles, selevel, serange, prefix):
         try:
@@ -889,7 +894,6 @@ class seluserRecords(semanageRecords):
     def __modify(self, name, roles=[], selevel="", serange="", prefix=""):
         oldserole = ""
         oldserange = ""
-        newroles = " ".join(roles)
         if prefix == "" and len(roles) == 0 and serange == "" and selevel == "":
             if is_mls_enabled == 1:
                 raise ValueError(_("Requires prefix, roles, level or range"))
@@ -943,10 +947,15 @@ class seluserRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Could not modify SELinux user %s") % name)
 
+        serange = semanage_user_get_mlsrange(u)
+        (rc, rlist) = semanage_user_get_roles(self.sh, u)
+        if rc < 0:
+            raise ValueError(_("Could not list roles for user %s") % name)
+
         semanage_user_key_free(k)
         semanage_user_free(u)
 
-        role = ",".join(newroles.split())
+        role = ",".join(rlist)
         oldserole = ",".join(oldserole.split())
         self.mylog.log("seuser", sename=name, oldsename=name, serole=role, serange=serange, oldserole=oldserole, oldserange=oldserange)
 
@@ -1160,6 +1169,10 @@ class portRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Could not set port context for {proto}/{port}").format(proto=proto, port=port))
 
+        (rc, tcontext) = semanage_context_to_string(self.sh, con)
+        if rc < 0:
+            raise ValueError(_("Could not convert context to string for {proto}/{port}").format(proto=proto, port=port))
+
         rc = semanage_port_modify_local(self.sh, k, p)
         if rc < 0:
             raise ValueError(_("Could not add port {proto}/{port}").format(proto=proto, port=port))
@@ -1168,7 +1181,7 @@ class portRecords(semanageRecords):
         semanage_port_key_free(k)
         semanage_port_free(p)
 
-        self.mylog.log_change("resrc=port op=add lport=%s proto=%s tcontext=%s:%s:%s:%s" % (port, socket.getprotobyname(proto), "system_u", "object_r", type, serange))
+        self.mylog.log_change("resrc=port op=add lport=%s proto=%s tcontext=%s" % (port, socket.getprotobyname(proto), tcontext))
 
     def add(self, port, proto, serange, type):
         self.begin()
@@ -1222,14 +1235,15 @@ class portRecords(semanageRecords):
 
         con = semanage_port_get_con(p)
 
-        if is_mls_enabled == 1:
-            if serange == "":
-                serange = "s0"
-            else:
-                semanage_context_set_mls(self.sh, con, untranslate(serange))
+        if (is_mls_enabled == 1) and (serange != ""):
+            semanage_context_set_mls(self.sh, con, untranslate(serange))
         if setype != "":
             semanage_context_set_type(self.sh, con, setype)
 
+        (rc, tcontext) = semanage_context_to_string(self.sh, con)
+        if rc < 0:
+            raise ValueError(_("Could not convert context to string for {proto}/{port}").format(proto=proto, port=port))
+
         rc = semanage_port_modify_local(self.sh, k, p)
         if rc < 0:
             raise ValueError(_("Could not modify port {proto}/{port}").format(proto=proto, port=port))
@@ -1237,7 +1251,7 @@ class portRecords(semanageRecords):
         semanage_port_key_free(k)
         semanage_port_free(p)
 
-        self.mylog.log_change("resrc=port op=modify lport=%s proto=%s tcontext=%s:%s:%s:%s" % (port, socket.getprotobyname(proto), "system_u", "object_r", setype, serange))
+        self.mylog.log_change("resrc=port op=modify lport=%s proto=%s tcontext=%s" % (port, socket.getprotobyname(proto), tcontext))
 
     def modify(self, port, proto, serange, setype):
         self.begin()
@@ -2012,6 +2026,10 @@ class nodeRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Could not set addr context for %s") % addr)
 
+        (rc, tcontext) = semanage_context_to_string(self.sh, con)
+        if rc < 0:
+            raise ValueError(_("Could not convert context to string for %s") % addr)
+
         rc = semanage_node_modify_local(self.sh, k, node)
         if rc < 0:
             raise ValueError(_("Could not add addr %s") % addr)
@@ -2020,7 +2038,7 @@ class nodeRecords(semanageRecords):
         semanage_node_key_free(k)
         semanage_node_free(node)
 
-        self.mylog.log_change("resrc=node op=add laddr=%s netmask=%s proto=%s tcontext=%s:%s:%s:%s" % (addr, mask, audit_proto, "system_u", "object_r", ctype, serange))
+        self.mylog.log_change("resrc=node op=add laddr=%s netmask=%s proto=%s tcontext=%s" % (addr, mask, audit_proto, tcontext))
 
     def add(self, addr, mask, proto, serange, ctype):
         self.begin()
@@ -2084,6 +2102,10 @@ class nodeRecords(semanageRecords):
         if setype != "":
             semanage_context_set_type(self.sh, con, setype)
 
+        (rc, tcontext) = semanage_context_to_string(self.sh, con)
+        if rc < 0:
+            raise ValueError(_("Could not convert context to string for %s") % addr)
+
         rc = semanage_node_modify_local(self.sh, k, node)
         if rc < 0:
             raise ValueError(_("Could not modify addr %s") % addr)
@@ -2091,7 +2113,7 @@ class nodeRecords(semanageRecords):
         semanage_node_key_free(k)
         semanage_node_free(node)
 
-        self.mylog.log_change("resrc=node op=modify laddr=%s netmask=%s proto=%s tcontext=%s:%s:%s:%s" % (addr, mask, audit_proto, "system_u", "object_r", setype, serange))
+        self.mylog.log_change("resrc=node op=modify laddr=%s netmask=%s proto=%s tcontext=%s" % (addr, mask, audit_proto, tcontext))
 
     def modify(self, addr, mask, proto, serange, setype):
         self.begin()
@@ -2240,6 +2262,10 @@ class interfaceRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Could not set message context for %s") % interface)
 
+        (rc, tcontext) = semanage_context_to_string(self.sh, con)
+        if rc < 0:
+            raise ValueError(_("Could not convert context to string for %s") % interface)
+
         rc = semanage_iface_modify_local(self.sh, k, iface)
         if rc < 0:
             raise ValueError(_("Could not add interface %s") % interface)
@@ -2248,7 +2274,7 @@ class interfaceRecords(semanageRecords):
         semanage_iface_key_free(k)
         semanage_iface_free(iface)
 
-        self.mylog.log_change("resrc=interface op=add netif=%s tcontext=%s:%s:%s:%s" % (interface, "system_u", "object_r", ctype, serange))
+        self.mylog.log_change("resrc=interface op=add netif=%s tcontext=%s" % (interface, tcontext))
 
     def add(self, interface, serange, ctype):
         self.begin()
@@ -2304,6 +2330,10 @@ class interfaceRecords(semanageRecords):
         if setype != "":
             semanage_context_set_type(self.sh, con, setype)
 
+        (rc, tcontext) = semanage_context_to_string(self.sh, con)
+        if rc < 0:
+            raise ValueError(_("Could not convert context to string for %s") % interface)
+
         rc = semanage_iface_modify_local(self.sh, k, iface)
         if rc < 0:
             raise ValueError(_("Could not modify interface %s") % interface)
@@ -2311,7 +2341,7 @@ class interfaceRecords(semanageRecords):
         semanage_iface_key_free(k)
         semanage_iface_free(iface)
 
-        self.mylog.log_change("resrc=interface op=modify netif=%s tcontext=%s:%s:%s:%s" % (interface, "system_u", "object_r", setype, serange))
+        self.mylog.log_change("resrc=interface op=modify netif=%s tcontext=%s" % (interface, tcontext))
 
     def modify(self, interface, serange, setype):
         self.begin()
@@ -2558,6 +2588,7 @@ class fcontextRecords(semanageRecords):
             raise ValueError(_("Could not create file context for %s") % target)
 
         rc = semanage_fcontext_set_expr(self.sh, fcontext, target)
+        tcontext = "<<none>>"
         if type != "<<none>>":
             con = self.createcon(target, seuser)
 
@@ -2569,6 +2600,11 @@ class fcontextRecords(semanageRecords):
                 rc = semanage_context_set_mls(self.sh, con, serange)
                 if rc < 0:
                     raise ValueError(_("Could not set mls fields in file context for %s") % target)
+
+            (rc, tcontext) = semanage_context_to_string(self.sh, con)
+            if rc < 0:
+                raise ValueError(_("Could not convert context to string for %s") % target)
+
             rc = semanage_fcontext_set_con(self.sh, fcontext, con)
             if rc < 0:
                 raise ValueError(_("Could not set file context for %s") % target)
@@ -2584,10 +2620,7 @@ class fcontextRecords(semanageRecords):
         semanage_fcontext_key_free(k)
         semanage_fcontext_free(fcontext)
 
-        if not seuser:
-            seuser = "system_u"
-
-        self.mylog.log_change("resrc=fcontext op=add %s ftype=%s tcontext=%s:%s:%s:%s" % (encode_nv_string("tglob", target), ftype_to_audit[ftype], seuser, "object_r", type, serange))
+        self.mylog.log_change("resrc=fcontext op=add %s ftype=%s tcontext=%s" % (encode_nv_string("tglob", target), ftype_to_audit[ftype], tcontext))
 
     def add(self, target, type, ftype="", serange="", seuser="system_u"):
         self.begin()
@@ -2668,10 +2701,15 @@ class fcontextRecords(semanageRecords):
             if setype != "":
                 semanage_context_set_type(self.sh, con, setype)
 
+            (rc, tcontext) = semanage_context_to_string(self.sh, con)
+            if rc < 0:
+                raise ValueError(_("Could not convert context to string for %s") % target)
+
             rc = semanage_fcontext_set_con(self.sh, fcontext, con)
             if rc < 0:
                 raise ValueError(_("Could not set file context for %s") % target)
         else:
+            tcontext = "<<none>>"
             rc = semanage_fcontext_set_con(self.sh, fcontext, None)
             if rc < 0:
                 raise ValueError(_("Could not set file context for %s") % target)
@@ -2683,10 +2721,7 @@ class fcontextRecords(semanageRecords):
         semanage_fcontext_key_free(k)
         semanage_fcontext_free(fcontext)
 
-        if not seuser:
-            seuser = "system_u"
-
-        self.mylog.log_change("resrc=fcontext op=modify %s ftype=%s tcontext=%s:%s:%s:%s" % (encode_nv_string("tglob", target), ftype_to_audit[ftype], seuser, "object_r", setype, serange))
+        self.mylog.log_change("resrc=fcontext op=modify %s ftype=%s tcontext=%s" % (encode_nv_string("tglob", target), ftype_to_audit[ftype], tcontext))
 
     def modify(self, target, setype, ftype, serange, seuser):
         self.begin()
diff --git a/python/semanage/test-audit-records.py b/python/semanage/test-audit-records.py
new file mode 100755
index 000000000000..42b8d85933f6
--- /dev/null
+++ b/python/semanage/test-audit-records.py
@@ -0,0 +1,286 @@
+#!/usr/bin/python3
+#
+# Verify that the audit records emitted by seobject when a record is added
+# or modified describe what ends up in the policy store rather than what the
+# caller passed in. Everything runs against a private, temporary policy
+# store: no root, no auditd and no SELinux enabled system are required.
+
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+import semanage
+
+# seobject imports sepolicy and setools when it is loaded. Install empty
+# stand-ins for them where they are missing, as is the case in CI.
+try:
+    import sepolicy  # noqa: F401
+except ImportError:
+    sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+
+try:
+    import setools  # noqa: F401
+except ImportError:
+    setools = types.ModuleType("setools")
+    setools.policyrep = types.ModuleType("setools.policyrep")
+    setools.policyrep.SELinuxPolicy = type("SELinuxPolicy", (), {})
+    setools.typequery = types.ModuleType("setools.typequery")
+    setools.typequery.TypeQuery = type("TypeQuery", (), {})
+    sys.modules["setools"] = setools
+    sys.modules["setools.policyrep"] = setools.policyrep
+    sys.modules["setools.typequery"] = setools.typequery
+
+sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
+import seobject
+
+BASE_CIL = """
+(typeattribute cil_gen_require)
+(roleattribute cil_gen_require)
+(handleunknown allow)
+(mls %s)
+(sid security)
+(sidorder (security))
+(sensitivity s0)
+(sensitivityorder (s0))
+(category c0)
+(category c1)
+(categoryorder (c0 c1))
+(sensitivitycategory s0 (range c0 c1))
+(role object_r)
+(role a_r)
+(role b_r)
+(type old_t)
+(type new_t)
+(roletype object_r old_t)
+(roletype object_r new_t)
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0 (range c0 c1))))
+(user staff_u)
+(userrole staff_u object_r)
+(userlevel staff_u (s0))
+(userrange staff_u ((s0) (s0 (range c0 c1))))
+(sidcontext security (system_u object_r old_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow old_t self (test_class (test_perm)))
+(context staff_ctx (staff_u object_r old_t ((s0 (c1)) (s0 (c1)))))
+(portcon tcp 9000 staff_ctx)
+(nodecon (10.0.0.0) (255.0.0.0) staff_ctx)
+(netifcon eth0 staff_ctx staff_ctx)
+(filecon "/old" any staff_ctx)
+"""
+
+STORE = "store"
+
+
+# libsemanage works out the store paths only once in the lifetime of a
+# process, hence every test rebuilds its store at the same location.
+def setUpModule():
+    global tmpdir
+    tmpdir = tempfile.mkdtemp(prefix="semanage-audit-test-")
+
+
+def tearDownModule():
+    shutil.rmtree(tmpdir)
+
+
+class RecordingLogger(seobject.nulllogger):
+
+    def __init__(self):
+        self.changes = []
+        self.users = []
+
+    def log(self, msg, **fields):
+        self.users.append(fields)
+
+    def log_change(self, msg):
+        self.changes.append(msg)
+
+
+class AuditRecordTests(unittest.TestCase):
+    mls = True
+
+    def setUp(self):
+        self.root = os.path.join(tmpdir, "root")
+        os.makedirs(os.path.join(self.root, "etc", "selinux"))
+        with open(os.path.join(self.root, "etc", "selinux", "semanage.conf"), "w") as f:
+            f.write("disable-genhomedircon = true\n")
+            f.write("[sefcontext_compile]\n")
+            f.write("path = /bin/true\n")
+            f.write("args = $@\n")
+            f.write("[end]\n")
+        base = os.path.join(self.root, STORE, "active", "modules", "100", "base")
+        os.makedirs(base)
+        with open(os.path.join(base, "cil"), "w") as f:
+            f.write(BASE_CIL % ("true" if self.mls else "false"))
+        with open(os.path.join(base, "lang_ext"), "w") as f:
+            f.write("cil")
+
+        semanage.semanage_set_root(self.root)
+        self.sh = semanage.semanage_handle_create()
+        self.assertIsNotNone(self.sh)
+        semanage.semanage_set_create_store(self.sh, 1)
+        semanage.semanage_set_reload(self.sh, 0)
+        semanage.semanage_set_check_contexts(self.sh, 0)
+        semanage.semanage_set_store_root(self.sh, "")
+        semanage.semanage_select_store(self.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(self.sh), 0)
+
+        semanage.semanage_set_rebuild(self.sh, 1)
+        semanage.semanage_begin_transaction(self.sh)
+        semanage.semanage_commit(self.sh)
+        semanage.semanage_set_rebuild(self.sh, 0)
+
+        # Do not depend on the host's policy, on mcstransd or on libaudit.
+        self.patch("is_mls_enabled", semanage.semanage_mls_enabled(self.sh))
+        self.patch("sepolicy", types.SimpleNamespace(get_real_type_name=lambda name: name))
+        self.patch("untranslate", lambda trans: {"SystemLow": "s0"}.get(trans, trans))
+        self.patch("audit", types.SimpleNamespace(
+            audit_encode_nv_string=lambda name, value, vlen: '%s="%s"' % (name, value)))
+
+        self.log = RecordingLogger()
+
+    def tearDown(self):
+        semanage.semanage_disconnect(self.sh)
+        semanage.semanage_handle_destroy(self.sh)
+        semanage.semanage_set_root("/")
+        shutil.rmtree(self.root)
+
+    def patch(self, name, value):
+        patcher = mock.patch.object(seobject, name, value, create=True)
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def records(self, cls, **attrs):
+        # __init__() looks at the policy configuration of the host, so skip
+        # it and set the attributes it would have provided.
+        records = object.__new__(cls)
+        records.sh = self.sh
+        records.noreload = True
+        records.mylog = self.log
+        records.valid_types = ["old_t", "new_t"]
+        vars(records).update(attrs)
+        return records
+
+    def mls_only(self, serange):
+        return serange if self.mls else None
+
+    def assertAudited(self, stored, user, setype, serange):
+        expected = (user, "object_r", setype, self.mls_only(serange))
+        self.assertEqual(stored, expected)
+        self.assertEqual(self.log.changes.pop().split(" tcontext=")[1],
+                         ":".join(filter(None, expected)))
+
+    # For one kind of record: add(key, serange, setype), modify() with the
+    # same arguments, and stored(key) returning the context in the store.
+    def check_context_records(self, add, modify, stored, old, new):
+        modify(old, "", "new_t")
+        self.assertAudited(stored(old), "staff_u", "new_t", "s0:c1")
+        modify(old, "SystemLow", "")
+        self.assertAudited(stored(old), "staff_u", "new_t", "s0")
+        add(old, "s0:c0", "old_t")
+        self.assertAudited(stored(old), "staff_u", "old_t", "s0:c0")
+        add(old, "", "new_t")
+        self.assertAudited(stored(old), "staff_u", "new_t", "s0:c0")
+        add(new[0], "", "new_t")
+        self.assertAudited(stored(new[0]), "system_u", "new_t", "s0")
+        add(new[1], "s0:c1", "new_t")
+        self.assertAudited(stored(new[1]), "system_u", "new_t", "s0:c1")
+
+    def test_port(self):
+        ports = self.records(seobject.portRecords)
+
+        def stored(port):
+            (rc, k) = semanage.semanage_port_key_create(self.sh, port, port, semanage.SEMANAGE_PROTO_TCP)
+            (rc, p) = semanage.semanage_port_query_local(self.sh, k)
+            con = semanage.semanage_port_get_con(p)
+            fields = (semanage.semanage_context_get_user(con), semanage.semanage_context_get_role(con),
+                      semanage.semanage_context_get_type(con), semanage.semanage_context_get_mls(con))
+            semanage.semanage_port_free(p)
+            semanage.semanage_port_key_free(k)
+            return fields
+
+        self.check_context_records(
+            lambda port, serange, setype: ports.add(port, "tcp", serange, setype),
+            lambda port, serange, setype: ports.modify(port, "tcp", serange, setype),
+            stored, 9000, (9001, 9002))
+
+    def test_node(self):
+        nodes = self.records(seobject.nodeRecords, protocol=["ipv4", "ipv6"])
+        self.check_context_records(
+            lambda addr, serange, setype: nodes.add(addr, "255.0.0.0", "ipv4", serange, setype),
+            lambda addr, serange, setype: nodes.modify(addr, "255.0.0.0", "ipv4", serange, setype),
+            lambda addr: nodes.get_all(True)[(addr, "255.0.0.0", "ipv4")],
+            "10.0.0.0", ("11.0.0.0", "12.0.0.0"))
+
+    def test_interface(self):
+        interfaces = self.records(seobject.interfaceRecords)
+        self.check_context_records(
+            interfaces.add, interfaces.modify,
+            lambda interface: interfaces.get_all(True)[interface],
+            "eth0", ("eth1", "eth2"))
+
+    def test_fcontext(self):
+        fcontexts = self.records(seobject.fcontextRecords, equiv={}, equiv_dist={}, equal_ind=False)
+
+        def stored(target):
+            return fcontexts.get_all(True)[(target, "all files")]
+
+        fcontexts.modify("/old", "new_t", "a", "", "")
+        self.assertAudited(stored("/old"), "staff_u", "new_t", "s0:c1")
+        fcontexts.add("/new", "new_t", "a", "", "")
+        self.assertAudited(stored("/new"), "system_u", "new_t", "s0")
+        fcontexts.add("/new", "old_t", "a", "s0:c1", "staff_u")
+        self.assertAudited(stored("/new"), "staff_u", "old_t", "s0:c1")
+        fcontexts.add("/new", "new_t", "a", "", "")
+        self.assertAudited(stored("/new"), "staff_u", "new_t", "s0:c1")
+        fcontexts.modify("/new", "", "a", "SystemLow", "")
+        self.assertAudited(stored("/new"), "staff_u", "new_t", "s0")
+        fcontexts.add("/new2", "new_t", "a", "s0:c1", "staff_u")
+        self.assertAudited(stored("/new2"), "staff_u", "new_t", "s0:c1")
+
+        fcontexts.modify("/new", "<<none>>", "a", "", "")
+        fcontexts.add("/none", "<<none>>", "a", "", "")
+        for target in ("/none", "/new"):
+            self.assertIsNone(stored(target))
+            self.assertTrue(self.log.changes.pop().endswith(" tcontext=<<none>>"))
+
+    def test_user(self):
+        users = self.records(seobject.seluserRecords)
+
+        users.add("new_u", ["a_r", "a_r"], "s0", "s0-s0:c0", "user")
+        logged = self.log.users.pop()
+        self.assertEqual(logged["serole"], "a_r")
+        self.assertEqual(logged["serange"], self.mls_only("s0-s0:c0") or "")
+
+        users.modify("new_u", [], "s0", "SystemLow")
+        logged = self.log.users.pop()
+        self.assertEqual((logged["oldserole"], logged["serole"]), ("a_r", "a_r"))
+        self.assertEqual((logged["oldserange"], logged["serange"]),
+                         (self.mls_only("s0-s0:c0"), self.mls_only("s0")))
+
+        users.modify("new_u", ["a_r", "b_r"])
+        logged = self.log.users.pop()
+        self.assertEqual((logged["oldserole"], logged["serole"]), ("a_r", "a_r,b_r"))
+        self.assertEqual((logged["oldserange"], logged["serange"]),
+                         (self.mls_only("s0"), self.mls_only("s0")))
+
+        # Listing the roles the user already has in a different order must
+        # not be recorded as a change of roles.
+        users.modify("new_u", ["b_r", "a_r"])
+        logged = self.log.users.pop()
+        self.assertEqual(logged["serole"], logged["oldserole"])
+
+
+class NonMlsAuditRecordTests(AuditRecordTests):
+    mls = False
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/python/semanage/test-fcontext-no-audit.py b/python/semanage/test-fcontext-no-audit.py
index 1ed9d791d78e..71b2dd8637fa 100755
--- a/python/semanage/test-fcontext-no-audit.py
+++ b/python/semanage/test-fcontext-no-audit.py
@@ -171,7 +171,7 @@ class FcontextNoAuditTests(unittest.TestCase):
 
         for message in (
                 'Successful:  resrc=fcontext op=add tglob="%s" ftype=any tcontext=system_u:object_r:test_t:s0' % spec,
-                'Successful:  resrc=fcontext op=modify tglob="%s" ftype=any tcontext=system_u:object_r:other_t:' % spec,
+                'Successful:  resrc=fcontext op=modify tglob="%s" ftype=any tcontext=system_u:object_r:other_t:s0' % spec,
                 'Successful:  resrc=fcontext op=delete tglob="%s" ftype=any' % spec):
             self.assertIn(message, self.messages)
 
-- 
2.56.1

