Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758787;
	b=nfT/GIEyC0wLSZcdH6Q6QXHZAh6/Qn/Zm9fkpqlGyYyrs7rS2gAmcITKMgjsAJAtGmUJ
	 OQXo/RBfZzV2mneNMrM+Xav6fj9fQwvQHRyWRUccGA8M4A6ejFuIcoU0x57eoOdjHt3Qm
	 sMtzp9y4uZLVQCGwUi/5FvsKNyhVhv6WESmAg5hpzqK1EjfFB1RWU/z0nE1kBNOWF/Omp
	 QF+NVMId8lF7TZy6x/6M6H0y5lPYlf2GMVfkYF0f58RMnEdvRtDSvLhieMWYzI6EdL01X
	 vFNP1UjvTpmRDUrSBMQhktQe096RJlfBtPyzub37+KHzzHmzxksBFYW0C21RsDyT3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zY247rcI2ht1Tu0EfB/8Zim4l9z2rfa3/Wf/1QKPIKI=;
	b=pnXc0qDNNYiSbBNEhv99CSMw0vrRwlW+Q4L1rAqEk0Hgqzw8Jd2LUPKwd87eQNG7YwW4
	 A2JRDKo8lZj0Fo5onhxVjUgoQDcqxKdCsBJ6S8b3OLJpxHc9w8XobwpRbxSKnfh+uxBYj
	 OWAskxlK2mTLVc/9TwTeLHWZo5Ftrx6tnyB2P6qaYGQoh6EVIcXS+Icgaz5Mmq0naNhs9
	 urBeiYoPvj2UhcHRGRw9LWbvpWJueYllwPre19+pUTzXZfgTjHlfz0SIdnAtT8Ufpc5aX
	 xp4+ZJ8mbBqRt9e9pkFfV1pjVDtK5rH/GGQ3YSDitOj1dcMFU8xT2cudy2aG28kBwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6s5olqW;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D43606A333
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D43606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6s5olqW
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55e5a699464so1579241cf.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758786; x=1797363586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zY247rcI2ht1Tu0EfB/8Zim4l9z2rfa3/Wf/1QKPIKI=;
        b=s6s5olqWw79EoawnXIESa7fVQhJr5jE19Spd65lVK68u+VHYra7kkdSUJLdji6UmG3
         tSq7qsA1hCDkvhZBSOTeaXKB/hQQGYVqDeOpUKuHpIqcWttnSLpQlklVGIcKK9EkQPso
         z2AI3W2UQqr8AuHnvZNfMPVrWZkemes7x1SYikCIUbVpxRquGOcqfTrQBJCVPKcYI1Gx
         hCh37q9AsLSJtEUPrbxyGbCib0c8bfBX3Iqe8+CDovfkiQZvq7gFAHIIOm3O0JCz51a0
         Dce33MpTOrFU4cmEbetlZBmSa28dKcgHye7fQaHPhVbWCsdSD9v2khawRXjCYTqEk8at
         kjBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758786; x=1797363586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zY247rcI2ht1Tu0EfB/8Zim4l9z2rfa3/Wf/1QKPIKI=;
        b=CZi5N7SPwhbCKhFuHRA/+GCxOq3CdDj6DjlGX5Iw/WFlx6SFVJK2yaqPo3HVJGLIJL
         SaQGxiX54iIBRvhHMc6v/icHAIFl/JDHCLufYYma+n1XVlbQSgUfwkGXQmGif3wLSjyg
         pAtrQfv7qMyoZ0UFhjLPDK7cu504jdnzOMaIAOCHQefcOjWhe1I58JO1uO9eATlmMZOx
         NDaKa7SgHR11MD1YcSihykHCS/1Afk+GlRqTCcH+/vXWy/5xhcTBNZbwvy7VhFMSn6DS
         qM46Un6HU57Iar2TgNB5ox9+JrIvihsF/EO3tw8a4cyR5hmvcDGD7Lv617+3DEevpafI
         epjw==
X-Gm-Message-State: APuU4Z+a6CbIKSrEeJbZX6fddbvn8OZWxSajBkC/V6IY01PT+g8CA28u
	/NKEEHZjsOHoz3+l/zjmVQqabQ3Zg2PC8CSZ6lf0g58QqRJMwc+XSla0FYZrOqvl
X-Gm-Gg: AZFdTZd3/30mvtgVsks42mdOGGGauKsLAvu5rBt2PBJzsC/zQNTb9isPFV2zn2IFYYi
	1+LpzJGEHregWG8UqrUZtZI35e6WWIL806wA9wq52FtJsvBErVmXfDj77ubS46GCUTJvRxcbRbb
	Sh/DkO0XyfDSeir3P0nPNZqXZT/wIX7NNArv/fW88JegImsj8Hsuk2pPQ4U8mM5CJ90qhlOKgPI
	B+dgq3BiYU+PeDqhdr+Pie+m+1NpUe5+I4Fj4xCcY0PYHMY6F1tvyyi2LsjgT5Gakuz9or1x2am
	SmmB1PJsgRQv2F5dhuk1/zIJugml/ZrQyUjOI5XcoYNiRRAljwtQwr7yNJk0lx7kkIv1bP0wx9e
	7N9u5tWy1uSda21LZmh1QGPqlYc0V/L2lMJ8h0ts/lsQbMAlyyH1Ac6DEYi2+UbGqxDRrCpyNMR
	1Dhq0R2EQk0rcM6+WB32Tl4qdrd8OtoeOwNeA7e7TJLsyE/YmF0/5RVLiXSwKXC5VWS9Ms/PUZh
	yhCwbrkzEusYw1OI3kFjW28l6KX59PpIchbxQXy79oz5khyvcaiYFeW3OmIrDQNGC2scz3b9kLS
	M4KxSQ826fidfOaXXaBFfkhhotZzdYmcElqbB/wLTGaTKG9rnK3HfBHM+MBTKK4KXtljjkAYPr9
	qdFKrUpb9+1gsLN6zg8CVlkX5AIvOg1T0xYo2L3vKBR6sfXsQaIvdG2y3zrDtHAHvu4IwsBuGvG
	L+AMAu0qdB2H23UPnYYAeVQkXophPpF+5WRl/9iyZ2/rXYSg==
X-Received: by 2002:a05:622a:488e:b0:535:14f9:3efc with SMTP id d75a77b69052e-55e7da59fa6mr1455561cf.53.1796758785496;
        Tue, 08 Dec 2026 11:39:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c230ea4sm4013931cf.2.2026.12.08.11.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:39:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/4] sepolicy: keep relabel paths literal in generated scripts
Date: Tue,  8 Dec 2026 14:39:28 -0500
Message-ID: <20261208193930.31603-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208193930.31603-1-stephen.smalley.work@gmail.com>
References: <20261208193930.31603-1-stephen.smalley.work@gmail.com>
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

Quote relabel operands in setup scripts and RPM scriptlets. Reject paths
that cannot be represented in a spec and insert relabel commands after
the other template substitutions.

Reference: ANT-2026-U5WOFLW7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/generate.py         | 38 +++++++++-----------
 python/sepolicy/sepolicy/templates/script.py |  4 +--
 python/sepolicy/sepolicy/templates/spec.py   |  2 +-
 3 files changed, 20 insertions(+), 24 deletions(-)

diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index 68abe4fa..f3606a14 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -23,6 +23,7 @@ import os
 import sys
 import stat
 import re
+import shlex
 from subprocess import Popen, PIPE
 import sepolicy
 from sepolicy import get_all_types, get_all_attributes, get_all_roles
@@ -1145,6 +1146,11 @@ allow %s_t %s_t:%s_socket name_%s;
 
         return newsh
 
+    def relabel_paths(self):
+        for path in (self.program, self.initscript, *self.files, *self.dirs):
+            if path:
+                yield path
+
     def generate_sh(self):
         temp = re.sub("TEMPLATETYPE", self.file_name, script.compile)
         temp = re.sub("DOMAINTYPE", self.name, temp)
@@ -1154,16 +1160,8 @@ allow %s_t %s_t:%s_socket name_%s;
             newsh = re.sub("TEMPLATEFILE", self.file_name, temp)
             newsh += re.sub("DOMAINTYPE", self.name, script.manpage)
 
-        if self.program:
-            newsh += re.sub("FILENAME", self.program, script.restorecon)
-        if self.initscript != "":
-            newsh += re.sub("FILENAME", self.initscript, script.restorecon)
-
-        for i in self.files.keys():
-            newsh += re.sub("FILENAME", i, script.restorecon)
-
-        for i in self.dirs.keys():
-            newsh += re.sub("FILENAME", i, script.restorecon)
+        for path in self.relabel_paths():
+            newsh += script.restorecon.replace("FILENAME", shlex.quote(path))
 
         for i in self.in_tcp[PORTS] + self.out_tcp[PORTS]:
             if self.find_port(i, "tcp") is None:
@@ -1191,17 +1189,6 @@ allow %s_t %s_t:%s_socket name_%s;
             selinux_policyver = selinux_policynvr[1]
 
         newspec += spec.header_comment_section
-        if self.type in APPLICATIONS:
-            newspec += spec.define_relabel_files_begin
-            if self.program:
-                newspec += re.sub("FILENAME", self.program, spec.define_relabel_files_end)
-            if self.initscript != "":
-                newspec += re.sub("FILENAME", self.initscript, spec.define_relabel_files_end)
-            for i in self.files.keys():
-                newspec += re.sub("FILENAME", i, spec.define_relabel_files_end)
-            for i in self.dirs.keys():
-                newspec += re.sub("FILENAME", i, spec.define_relabel_files_end)
-
         newspec += re.sub("VERSION", selinux_policyver, spec.base_section)
         newspec = re.sub("MODULENAME", self.file_name, newspec)
         newspec = re.sub("DOMAINNAME", self.name, newspec)
@@ -1220,6 +1207,15 @@ allow %s_t %s_t:%s_socket name_%s;
         # Remove user context file from non users spec file
         if self.type not in (TUSER, XUSER, AUSER, LUSER, RUSER):
             newspec = re.sub(".*%s_u.*" % self.name, "", newspec)
+        if self.type in APPLICATIONS:
+            relabel = spec.define_relabel_files_begin
+            for path in self.relabel_paths():
+                # RPM expands macros and joins physical lines before the shell
+                # sees quotes. Keep unrepresentable paths out of the spec.
+                if any(c in path for c in "%\r\n\\"):
+                    raise ValueError(_("Cannot represent path in RPM spec: %r") % path)
+                relabel += spec.define_relabel_files_end.replace("FILENAME", shlex.quote(path))
+            newspec = relabel + newspec
         return newspec
 
     def write_spec(self, out_dir):
diff --git a/python/sepolicy/sepolicy/templates/script.py b/python/sepolicy/sepolicy/templates/script.py
index b84b487a..128f726d 100644
--- a/python/sepolicy/sepolicy/templates/script.py
+++ b/python/sepolicy/sepolicy/templates/script.py
@@ -80,8 +80,8 @@ sepolicy manpage -p . -d DOMAINTYPE_t
 """
 
 restorecon="""\
-# Fixing the file context on FILENAME
-/sbin/restorecon -F -R -v FILENAME
+# Restore the file context.
+/sbin/restorecon -F -R -v -- FILENAME
 """
 
 tcp_ports="""\
diff --git a/python/sepolicy/sepolicy/templates/spec.py b/python/sepolicy/sepolicy/templates/spec.py
index 433c298a..92ea8b5e 100644
--- a/python/sepolicy/sepolicy/templates/spec.py
+++ b/python/sepolicy/sepolicy/templates/spec.py
@@ -82,5 +82,5 @@ define_relabel_files_begin ="""\
 """
 
 define_relabel_files_end ="""\
-restorecon -R FILENAME; \\
+restorecon -R -- FILENAME; \\
 """
-- 
2.56.1

