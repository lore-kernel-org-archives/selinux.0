Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758786;
	b=TgbE8xod8utl87j4yFklfQKdefJE2qAxz9lEaMGpIYqTvNNvixCYCbsekiOU1kaSiPj1
	 IXrPwge8PF+uEQ7QvRnq4ExaYaVlGwtb1fjx36crU6MfjYEbPrynHEOZLpuHvOtmnK3V5
	 +AEgvdrgSj3+1QCISz1iLKkkggBoIHah2yIAA4zVFGvJqYjLWgVynlVLilexaxoMH0dFZ
	 Y6r9EFVLAyzpyIb122EC69kzUER76ZW/uW9zKdOVYDBi4oeI23bP4rOhJx/tyJaIzAdoO
	 +rxESfn9teApqDCrakqWaNPOEiMPzqotBLGXK2XNPsb90Gnkb+CIAxw/VzK2o4AKIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xqd7onZ8rq/yE4i1THcq9O4y9tqaH72xs76IpT7l5L4=;
	b=lF5RfWhvh0JnRsvzlnRLaym+Zt1FbEneVfgfUusr9qyVY0jjaarS3i69QEHSBJxHZtdy
	 lJ6D0REEN7usRyhrZYPGK9jr/4cKQs4Pp1SzdVrC6Sah+ESgLE/A09nuuTJeso6pUU2RB
	 5oxEBv5OTOeI/wg0WtDKo83FtnuWvhjGiTm0tbniUS/elKBEcQRvIFS+3nYmvSwbj/hi6
	 5bRgMvKZ3tM50aVMHKcTgUWMIddyoaIvwNw9QXJvYnL2dvqSLgUUurBFHO/et1AZhFFqM
	 uLhhM19BVrH12zAOqIVZHkZD8pVh7SO7jMd76j5bLsPB89/EBex+59kiGcyOrNaN21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m4/ZqWEL";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3365A606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3365A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4/ZqWEL
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5364d86f7f0so1449971cf.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758785; x=1797363585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xqd7onZ8rq/yE4i1THcq9O4y9tqaH72xs76IpT7l5L4=;
        b=m4/ZqWEL74fVSB19zjelGVoaEGQ5Iq5KIfziiPvb50DnM+S4Qpzfp1oTGUo0uk5DiD
         My32UyL1z8AMr9GFMC8hynqx5tV7qgWj0zQ/wAUljiuOqNWnVRtAXrubDEuuE3oKpcQO
         vR3/0/cLgsln7cyAwjAHUBVVn0yziQM79dU+FxUkNSJiRNm5aOw7gRCnN4CD/yk6rqi/
         xtI0J9gPIJyWAWL9xgi8xdchbMnWsft8qvUPqqMgk+CPtAwm5lBTQdZUQ53yZhrNju8g
         Wxo+eQeo/FsOcwhr8ZVoQ0siRU/7edKKpZ90d2lwnMcMtAgYf8NtQMPPSZHp35NkSsa/
         ADnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758785; x=1797363585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xqd7onZ8rq/yE4i1THcq9O4y9tqaH72xs76IpT7l5L4=;
        b=f6LKwLJz0AZ9FoXuipAXBzbrCvIZ6mMyBCv9aylY/OCV7QYKyKAY1HNRN7t9FobyE8
         N9RgzeLVPO6rX4MBU60KJ8BLrBQNhntcmds+7Lhiyz8MbquKnum+3z45bwVUdloSvAuB
         5JnXQ+LB+w8K0lphcFm1ZL/IDBzZOjUQkORlj/kuW7dfB0lPJT0T7nbllDIeOAVhGodo
         VW8lmswmZY3vhyT+Xs83lrXwQ37MR3kbUDjQkJqe6GH51EU0S3wuxZjsmA3BC+iCtSc4
         C7IAlKsGI/2G2E99IS7GqWkIgYR9z1/xqbwESb8Py6p8U7Tsh3qlYlZMNJ3DAUD3eC4H
         6kXA==
X-Gm-Message-State: APuU4Z+lMUjqbBveRbiGdDDJtRjxDpsSQj6BZyzVCNRwOYqa73R0/weK
	sOMaj4UA8vqnaiYmwooECrJhkO+ExA4cyVpWEa6YZpeTTJcTu/6zR1XoJq59JCYx
X-Gm-Gg: AZFdTZcyWrgYDwoDZrcbC2rhOwKpdtnlesldTmE5BMJKDTYZlrgCTW/7+nCeMwwDN1q
	wkQ65Ojtd0EpbLVO/luPmuj0owNwanba0FZDnbyXKk7JDNDs8FCfAib47f7jJvCWn+pTdJrJy6j
	Nr3cdlexU1z4Ga0c+FyUqy6FzMBlqSlGgucTItumZOyN6Yd+mRcbRgrv+m3VtE9+PigKC5RZ8Q8
	ZdEWGvQ4tqQ65Jt8q8pwYXXcFbj0/4VQegLQmmmL1jNI6vGUzVjFyn6MUWQ0qwomkL/wVoGac3S
	aVvTM2ED+S1xkGOGI+SnGwJ6TElZ+oAks1j8nFnyryH1PbTbH4q3LbIMBlkitT9XUOTj2j3rrIH
	+4ExsM2rF9vJZtQhO1A5tNYh2PjqJRuABX9b03j5OVqTSgSxtLvcSadwwuypmbhEx+oPwtWMRq0
	LRHsurumlJ4nIyxoWa7dl4nVIRF3XvksV6M8C/qN+xMPoIR3OfrfbfwLEqwNvEVfeQ/zJ9cE3+B
	9EnNldilliumZtJZGFARJ/rVtDXq1aZ8tk4ru0gQFfa/mg4FKUg27Qzu/P6vSCZJCJFq8VV9/Hh
	JMKckBkqN7oXX2IC9s7Sy3XS4e18ys1YA8xYNFxCWWECfSSe62pf8CfQUt1vKuEGKwQdqY9zkIP
	tudUsJ5XwbOgVuNtO/j0BTAhbQ4JVXea/FnIGJB99WggvYcvuKmRDQWAbUMNzlGjnPpiB4bF4aW
	b9N7m/x87CFlPTreR4IvkWwiCzQPtQ0aOOMZ2Lu5/gAYZ5qg==
X-Received: by 2002:ac8:5751:0:b0:533:9753:4e03 with SMTP id d75a77b69052e-55e7d6b7e7amr2696841cf.0.1796758784805;
        Tue, 08 Dec 2026 11:39:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c230ea4sm4013931cf.2.2026.12.08.11.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:39:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/4] python/sepolicy: run nm without a shell in gen_symbols()
Date: Tue,  8 Dec 2026 14:39:27 -0500
Message-ID: <20261208193930.31603-2-stephen.smalley.work@gmail.com>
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

Invoke nm with an argument vector and select undefined symbols
in Python.

Reference: ANT-2026-U5WOFLW7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/generate.py | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index 78ba3f13..68abe4fa 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -23,6 +23,7 @@ import os
 import sys
 import stat
 import re
+from subprocess import Popen, PIPE
 import sepolicy
 from sepolicy import get_all_types, get_all_attributes, get_all_roles
 import time
@@ -1416,12 +1417,21 @@ Warning %s does not exist
 
 """ % self.program)
             return
-        fd = os.popen("nm -D %s | grep U" % self.program)
-        for s in fd.read().split():
-            for b in self.symbols:
-                if s.startswith(b):
-                    exec("self.%s" % self.symbols[b])
-        fd.close()
+        # The program path can be user-supplied, so do not pass it to a shell.
+        try:
+            p = Popen(["nm", "-D", "--", self.program], stdout=PIPE,
+                      universal_newlines=True)
+            out = p.communicate()[0]
+        except OSError as e:
+            sys.stderr.write("nm: %s\n" % e)
+            return
+        for line in out.splitlines():
+            if "U" not in line:
+                continue
+            for s in line.split():
+                for b in self.symbols:
+                    if s.startswith(b):
+                        exec("self.%s" % self.symbols[b])
 
     def generate(self, out_dir=os.getcwd()):
         out = _("Created the following files:\n")
-- 
2.56.1

