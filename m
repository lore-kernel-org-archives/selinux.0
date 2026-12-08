Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758787;
	b=YSU9ZidAzIIaFrcYtDW7BGCOirapKTieYfj1hY6cqA/TQkuqkHPXqVwK4Snnt8L55uSj
	 /INTEuIlmBU/8C8DQp12eGf8SZJkKFco9NZewMaRouHD0O30wH6hMmYoQWzQk7SSGDv6L
	 XoCEJ9kVa13Q2I8xQUcilq6iPXBJkAItLwtpUzrMb3BglBbpo0tDXsvSEIZcxQDTqWkYC
	 Y0SyMfOCqeHjHlXdrm7/YZshPaAlcgLVkVaS2aOVYTgFfzA7AkXUhFj1yO3vTgACXPdAX
	 zEqfJNTYm2/1AWZMM6v1exx5Jt+gZ/ZndMcwmRVAQJ4wIJYveGfxgCgcSleiszWAVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lzz2lDTolcTbsXLGWq0iReRsNx07fK09TToCrSyTZj8=;
	b=vIDQpBP+GnUPvRwILtXVDjaH3wWKrQszirnT5EXzOxv6wmV76mB6oZA5+Im/aENwPlZl
	 RFwVe6A94aXOM0bMdUI7kwFSS+G8JWDWhv7z59LNDqXX+ZTR2JC5BLlOXIMA53co3qeGc
	 exfcUB0BlFZgtzGVzuSnLJrVWuW1yZqDXhh2qln+Z4vm7Wr/zWIXyRrwps1V4iulUcntE
	 gL4lDcAM4JRmNimZlVGQQJwoNIlHTRzIMQSit9l8w6PT0DoffAnI7MiRh/MwevtyfwgAx
	 EmbQeMoVPSQi46HbWLSTh+PGKBjZcFMevR17hSMZLflC8q4I7CZ4S4GmcuxX0UgQGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJJzYYAJ;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F7F606A32F
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F7F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJJzYYAJ
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d3563e50eso1829361cf.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758786; x=1797363586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzz2lDTolcTbsXLGWq0iReRsNx07fK09TToCrSyTZj8=;
        b=LJJzYYAJQWfWT1iet6SebzzkMiBMvkV2zi5i8hhPaAQPsy0U6EVbU5l+HnUkuT7p6K
         4LwPjbXUcVFYrR5ov/d+MymclzWNcKLii0eJ3lEArzMrmtVFzvgPtX7nBoPzSIVJV6RE
         kX2YOaUDi6rifhyrYg/s5SwRo8wqsjNbEYWNUv8MHjonBMSWJfaD6xiO83V3pX+Dw50x
         /j1H6lDlKJBbiqK5NwvDtRsm7mSDN4oN8o2hOvG6wqM1JeH8lqltv1s0R4C7rQwJuQG4
         u5xPxGlesfmUKceMyebFgelaFPRJlJI6OcF03tczuy8GPZUVELrlhr3ZYsgg0W93ydqp
         CuKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758786; x=1797363586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzz2lDTolcTbsXLGWq0iReRsNx07fK09TToCrSyTZj8=;
        b=jwR6i8MZqB/vuZdCjTZRLY/9TvYYJdqHw5HzsmPDOatGz07kgWAbKfGjYLdalc8cie
         OC03hOxI3FPyBY0IgBR5yfuD+zrzs4vwUSLDduG47BQnZSZvh9Ws1TG/YTNvJyMceD/8
         vQg4I/Rc4Fee1OtSPz8t9flCCOGJLePRn9PGizt0V2cGecB4ftxlBeRHcH2hOPM+yUes
         PpdaYQ2ilKWyu3u+9+kJTkkx4ML8IEKhE300vGf7YlKA5GRsWLCWQD+N088mqr78U1Bq
         k6BkrhjusQN42SAwmaKg7T2mv0g+KRHOhKWxacaSST3zQBVvQnt8/C55n8HwyP/zL5lm
         R2xQ==
X-Gm-Message-State: APuU4Z8at3piStmHQVgwHLDdZ5SRBajT8mBmSJMPZ1PMBXDh9W2oJnic
	c9kLpEfM9oTlGbcUyBLl614Mx2OVhE9Z6B5ytJg9WPUAslQPneGVD6lzHV/Xn4fL
X-Gm-Gg: AZFdTZfVa6t7ZTktVkdrV7y3r5wq2+PN+g3YFbJS4lVdFtdCB1ngdLgKqtP8jHmTmlM
	aI+URRSjl4JNGigNMXZ2M42qIbVoTOBfB8sEGB6lr2XCJTgIA1wajIz21snXGOoZUogQPnXP/M0
	3m2WjQZrZPWTILYLKEOKT+/k9WMH0YQ6JkGaHUpNSmzHxz8WhQfXLnkHSJr+F3VxknQcyXwecq5
	BgaQQTVWjTQmB4BCARWfXJqE15mp/tx53RPHFM9qRk+aZRn+mMtdTA7LJBZwnNwKTfV95T0LuYO
	RQEyCNJX84iOHrNglGSNOjiNMS+2YQD6SVGETK++7IiZsnxJ9+fYeQ0qFTBmga3ex3vrBEkSjKE
	rl6RVXYrgxash232XdG8NrIt+btE9/8RQ3Am0nRP++sG2iaOfRm9p+EVn1t5pAF49igqpNso8Zk
	UJzZM0/Pz2o+TLhHeTj7925Q5w1wytbrSERWj5Ldf43Bv2FazzBn7Pt0GTzzhZ2PVH+0V1/7oYM
	cNNsMM0R9gkv6YTgIIRpTY/9UbTylBzLxURyLuZMumsYNeIa8kKa9FupsUmzmxIitqJTS39LWf0
	y8MVASDAAtBQfuegkyuP/ne/Fcojke2hDjiCGUwfQDNNlogNqpHuSOBQYeyOhGyUSYGTYHVstqJ
	L1lbSix4jxgcUK7I8t2aUc3X4/bQqNLvYLIISIqv+eey/Ph5d7fU7M0c4Rl5UK7d9LPiizhaHtm
	CdC/okYTqoNXyZacqFUFRIRJiio3Dq6/tU/FZTiT7+eMN8CA==
X-Received: by 2002:a05:622a:1b13:b0:55d:3721:8733 with SMTP id d75a77b69052e-55e7da3a7b9mr1400611cf.33.1796758786213;
        Tue, 08 Dec 2026 11:39:46 -0800 (PST)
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
Subject: [PATCH 4/4] sepolicy: render file-context template fields in one pass
Date: Tue,  8 Dec 2026 14:39:29 -0500
Message-ID: <20261208193930.31603-4-stephen.smalley.work@gmail.com>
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

Substitute the module name and escaped pathname only in the template.
Keep the resulting fields intact for each kind of file-context rule.

Reference: ANT-2026-U5WOFLW7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/generate.py | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index f3606a14..4a4faac8 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -1087,20 +1087,23 @@ allow %s_t %s_t:%s_socket name_%s;
         return newte
 
     def generate_fc(self):
+        def render(template, path):
+            pattern = re.escape(path)
+            return re.sub(r"TEMPLATETYPE|FILENAME|EXECUTABLE",
+                          lambda m: self.name if m[0] == "TEMPLATETYPE" else pattern,
+                          template)
+
         newfc = ""
         fclist = []
         for i in self.files.keys():
             if os.path.exists(i) and stat.S_ISSOCK(os.stat(i)[stat.ST_MODE]):
-                t1 = re.sub("TEMPLATETYPE", self.name, self.files[i][2].fc_sock_file)
+                template = self.files[i][2].fc_sock_file
             else:
-                t1 = re.sub("TEMPLATETYPE", self.name, self.files[i][2].fc_file)
-            t2 = t1.replace("FILENAME", re.escape(i))
-            fclist.append(re.sub("FILETYPE", self.files[i][0], t2))
+                template = self.files[i][2].fc_file
+            fclist.append(render(template, i))
 
         for i in self.dirs.keys():
-            t1 = re.sub("TEMPLATETYPE", self.name, self.dirs[i][2].fc_dir)
-            t2 = t1.replace("FILENAME", re.escape(i))
-            fclist.append(re.sub("FILETYPE", self.dirs[i][0], t2))
+            fclist.append(render(self.dirs[i][2].fc_dir, i))
 
         if self.type in USERS + [SANDBOX]:
             if len(fclist) == 0:
@@ -1110,12 +1113,10 @@ allow %s_t %s_t:%s_socket name_%s;
             raise ValueError(_("You must enter the executable path for your confined process"))
 
         if self.program:
-            t1 = executable.fc_program.replace("EXECUTABLE", re.escape(self.program))
-            fclist.append(re.sub("TEMPLATETYPE", self.name, t1))
+            fclist.append(render(executable.fc_program, self.program))
 
         if self.initscript != "":
-            t1 = executable.fc_initscript.replace("EXECUTABLE", re.escape(self.initscript))
-            fclist.append(re.sub("TEMPLATETYPE", self.name, t1))
+            fclist.append(render(executable.fc_initscript, self.initscript))
 
         fclist.sort()
         newfc = "\n".join(fclist)
-- 
2.56.1

