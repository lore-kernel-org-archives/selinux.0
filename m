Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660239;
	b=uLE66WEejsdA7m8KgARMvCddCmXcBS8d8KsT3+uY0I93JpfPDEfWmiuphQEMkhdRRyxy
	 T1VsNPIXhy6jLd3zOLPZtVQgfLQCAX+EjvKMZGTyhYWUY2i+HL2NJUK42oLqWdJPw41ht
	 jXAFXvcti1ZnRDK5n3iE5yDahaUMWnLa9bu+qADhao4+B1vZHMG70zAh58AS12KEia1RK
	 LrPseaCK0cLbKHk6nqDmbj0xXt6UQBrl6MmtkhR5MbDuIHD7DBXi52O5kihC6GA1Tev2D
	 in+TMM+3ygtJ/7PkTNUSW5vaVNjBPkRcJsynTiDgBXun+RlVwexRNG36zJ+EfsNOleA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FagCSopfAfiZrJri+NHn3DD/NM0f5DvrftaQ8oxNa6I=;
	b=c3uOXYhdbr5VM5w4niQbuCisE2Chlx2HBYvIx5VA4YoCoTmOrK5t3d8TXdBTngjHVWk/
	 cdeJWeqe2F5HFhbph/1oCQQ1LeldgFMaP4EfVHwYdUbx8aKPuXqCbKi8H4lpW74HW+x0l
	 p5XUSu1/GLc+fPmelgJB9BZSgxBdzj7djBel6sXKi1Vio1qCE3oGcRTKOGgAdtFlFV1mV
	 BViVokVU06v0fQqI/8zwWi3nTp1jgwtYRKJNPYzXlVO0YItvmpHZGxn6EcHGbiZHox1l4
	 Crh20xFZ0VC9EehVlpA8V8ACk/g7rxwtwmkSDNy9JqurT5IE+1sM9tfccpzi4ES705A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8TVaTCs;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A16606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8TVaTCs
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-926a5a609fbso4537586d6.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660238; x=1799265038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FagCSopfAfiZrJri+NHn3DD/NM0f5DvrftaQ8oxNa6I=;
        b=q8TVaTCsAo9UIta73UQu9JjVvbP2xdN25K2t/smMyBp+5gM7vF53O3yy592RLZLcGW
         VQrv9imTGIF1Z1XZUIJw52JtXSgavikLNOn6o+BlXo1TBasS2EHrsdbFcy0HmjD0tR3j
         /yuXXgDLDHYq8LToUQd2CWx7I++yADbMpprAGdZZCSbuaLD545G+JNEcsxR+TBNs+a9L
         wMCTUdVG9lJwqIyAOpgC4qqFHPIEhmZXVtd6177ihoJ48+uhCTEuPrzNgMxDWRmqTCaB
         H5DbPg8Zdef1YxofW3ulxhA0u/8g2vnxa3h+KnZH6fTWsy5vcIO+9qAkEvIwglIEnHBs
         LtyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660238; x=1799265038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FagCSopfAfiZrJri+NHn3DD/NM0f5DvrftaQ8oxNa6I=;
        b=xdrHJikXI7FAIO+BHfY/9RUSzANZFV8dUmOPQiXELYy5dhHtPQhBIJtEzzTNgHjSEu
         5JKMid7xENgiqbLDtMMABlS1krbcwn7peaiHtFxvdg2aGEvZHOhTdjg6/elGyMro/RKB
         mFheVquirOEr5CXKJ9CTpfNNsvdrpMEU6IO70cS6U0kqChA3Ts8+ktqb8wkkoTl9+8Va
         ny3xSYpq1HeO905VbdYS7s7EtXTmcpEpla5aQRplNWWJLuUbU9IYBEIBZNu32pzybblB
         KzrXUd+O9rNaMwTb019hv9raIFtz9jtxWKCrJ8To2Q24toGHbpGg5LB+HDPuj5vc0q5l
         ouBw==
X-Gm-Message-State: AB4q+uHasKpyq4Oi86Ldwpz/EwFodKf9vrV2RCrMu3WCcG0Iqk4Bm+wG
	M2sb2PBVcT2GCnIstjLVf5ZNuPpKg70WJ6r8LMb71yO7fCvqV1qYmM6JVOwQ831y
X-Gm-Gg: AZFdTZfA+PfA/YfcKm/vevKWx5U7nx6zdbVLhabk0ZnUkShaUPTdq2awBWp+nN4jHWa
	s/cylKFPSmi69wsPO0kPFtH5+lhStatTCw+Ib4KK7z5bmopFLxfNH6qoLos7c98VioiYxfrJsoZ
	Qknj+YpIryRlLbVWIWmwF0K3IstksoyoSJjYRL0gUgY/bluuhL0VBfJJLPmuiibuE3n0eQOeWcl
	yiezquPvoRQKbDbufRuqHaq7GLX3KmldUwRxl1Z88HLMyWjbUvwgrEsk58UwFugGSmFAE1Bd+p7
	7nEbvnEo8n2aK1pKpr39AZnfkDI6PpE5YEevAAT+XCCq4JUCv34ewqV+7VHUH2CLS4S+SDnyh3B
	gtZuD7/y5qj06VUfZ3EIUSzRqDIPe7a9hfsEJ6oMwnPhvlkYE3G095gKvPON6pZ9K71sU48W2RZ
	LC58MJGF7mTeZ4jcv+//aqiAhv7DWEllHzMCgB7HxuUI+ghRL+82RfAr2rJxjzyWWnKNqmhyrOs
	KEXN8qGOqFfitDCI8JdBVg5rQC27/jY8jpYvdMnPlMtI7fVZYfSlDQ3TlDSnZjMHDA0ruFHayXh
	hNzOcJnnmrmWivCldu4uEVmnhXQTbIAXIMsEBvo+xJ0NkprcXsmllBH4m9AVKPCYvgTJGIu0qkX
	4G+2M5RX6a3uZOr4HVA4YLdQWV0n7P20/miSrF+ua6/Gz6ltZ4d8oquO6CnZoNrpatmkMLZVwpS
	aLr6P4UFpFRw69OWMjYOJfNiNnQASbjTp1r5kWqMQlhmKVi9pQVj1hlbWx4E8KW/mu7ykd
X-Received: by 2002:a05:6214:5989:b0:924:9260:2727 with SMTP id 6a1803df08f44-9249cffd9e8mr480432086d6.9.1798660238216;
        Wed, 30 Dec 2026 11:50:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 28/37] setsebool, semanage: say in the manual pages what -N leaves out
Date: Wed, 30 Dec 2026 14:47:58 -0500
Message-ID: <20261230194807.4107545-29-stephen.smalley.work@gmail.com>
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

Since commit 7f3e2c33933a ("semodule, setsebool, semanage: disable the
reload before the transaction begins") setsebool -N and semanage -N do
not reload the policy when their transaction begins by recovering from
an earlier failed commit either.  semodule.8 says so for semodule -n.
Say it in setsebool.8 and in the semanage manual pages that describe
-N as well.

Fixes: 7f3e2c33933a ("semodule, setsebool, semanage: disable the reload before the transaction begins")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/setsebool/setsebool.8 | 4 +++-
 python/semanage/semanage-boolean.8    | 2 +-
 python/semanage/semanage-dontaudit.8  | 2 +-
 python/semanage/semanage-fcontext.8   | 2 +-
 python/semanage/semanage-ibendport.8  | 2 +-
 python/semanage/semanage-ibpkey.8     | 2 +-
 python/semanage/semanage-import.8     | 2 +-
 python/semanage/semanage-interface.8  | 2 +-
 python/semanage/semanage-login.8      | 2 +-
 python/semanage/semanage-module.8     | 2 +-
 python/semanage/semanage-node.8       | 2 +-
 python/semanage/semanage-permissive.8 | 2 +-
 python/semanage/semanage-port.8       | 2 +-
 python/semanage/semanage-user.8       | 2 +-
 14 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/policycoreutils/setsebool/setsebool.8 b/policycoreutils/setsebool/setsebool.8
index f54664fb5c2a..ba4aa5fcb7f9 100644
--- a/policycoreutils/setsebool/setsebool.8
+++ b/policycoreutils/setsebool/setsebool.8
@@ -18,7 +18,9 @@ are not changed.
 If the \-P option is given, all pending values are written to
 the policy file on disk. So they will be persistent across reboots.
 
-If the \-N option is given, the policy on disk is not reloaded into the kernel.
+If the \-N option is given, the policy on disk is not reloaded into the kernel,
+neither after the commit nor when recovering from an earlier failed commit at
+the start of the transaction.
 
 If the \-V option is given, verbose error messages will be printed from semanage libraries.
 
diff --git a/python/semanage/semanage-boolean.8 b/python/semanage/semanage-boolean.8
index 064c494ad728..d634424df327 100644
--- a/python/semanage/semanage-boolean.8
+++ b/python/semanage/semanage-boolean.8
@@ -20,7 +20,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I  \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I  \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-dontaudit.8 b/python/semanage/semanage-dontaudit.8
index 51d1f4b6b0e0..9dbc4afb0b3f 100644
--- a/python/semanage/semanage-dontaudit.8
+++ b/python/semanage/semanage-dontaudit.8
@@ -21,7 +21,7 @@ Show this help message and exit
 Select an alternate SELinux Policy Store to manage
 .TP
 .I   \-N, \-\-noreload
-Do not reload the policy after commit
+Do not reload the policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 
 .SH EXAMPLE
 .nf
diff --git a/python/semanage/semanage-fcontext.8 b/python/semanage/semanage-fcontext.8
index 9b3f4e14fb03..8a4fcd839d03 100644
--- a/python/semanage/semanage-fcontext.8
+++ b/python/semanage/semanage-fcontext.8
@@ -46,7 +46,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-C, \-\-locallist
 List local customizations
diff --git a/python/semanage/semanage-ibendport.8 b/python/semanage/semanage-ibendport.8
index 53fe4ee8512a..60c9b91cdc2a 100644
--- a/python/semanage/semanage-ibendport.8
+++ b/python/semanage/semanage-ibendport.8
@@ -18,7 +18,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-ibpkey.8 b/python/semanage/semanage-ibpkey.8
index 6cc5e02fbcb6..1f12a7923620 100644
--- a/python/semanage/semanage-ibpkey.8
+++ b/python/semanage/semanage-ibpkey.8
@@ -18,7 +18,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-import.8 b/python/semanage/semanage-import.8
index ebcc1dc78313..68eb3b277bb6 100644
--- a/python/semanage/semanage-import.8
+++ b/python/semanage/semanage-import.8
@@ -25,7 +25,7 @@ Every line of the file is parsed before anything is changed. The lines that dele
 show this help message and exit
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-interface.8 b/python/semanage/semanage-interface.8
index 080db70b6ec2..4f0470a07c1d 100644
--- a/python/semanage/semanage-interface.8
+++ b/python/semanage/semanage-interface.8
@@ -20,7 +20,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I  \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I  \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-login.8 b/python/semanage/semanage-login.8
index 9076a1edcedb..7bfe5fa908f3 100644
--- a/python/semanage/semanage-login.8
+++ b/python/semanage/semanage-login.8
@@ -20,7 +20,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I  \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I  \-C, \-\-locallist
 List local customizations
diff --git a/python/semanage/semanage-module.8 b/python/semanage/semanage-module.8
index 6913b0cd47d9..6d893e4f12d5 100644
--- a/python/semanage/semanage-module.8
+++ b/python/semanage/semanage-module.8
@@ -18,7 +18,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-node.8 b/python/semanage/semanage-node.8
index c78d6c3eaf76..0ed00df64dea 100644
--- a/python/semanage/semanage-node.8
+++ b/python/semanage/semanage-node.8
@@ -20,7 +20,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-permissive.8 b/python/semanage/semanage-permissive.8
index 0414a850082a..70e35f6336da 100644
--- a/python/semanage/semanage-permissive.8
+++ b/python/semanage/semanage-permissive.8
@@ -33,7 +33,7 @@ Extract customizable commands, for use within a transaction
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload the policy after commit
+Do not reload the policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-port.8 b/python/semanage/semanage-port.8
index 0df442901378..7e5666aa5fc2 100644
--- a/python/semanage/semanage-port.8
+++ b/python/semanage/semanage-port.8
@@ -18,7 +18,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
diff --git a/python/semanage/semanage-user.8 b/python/semanage/semanage-user.8
index 0cb827656db6..406f82a684a3 100644
--- a/python/semanage/semanage-user.8
+++ b/python/semanage/semanage-user.8
@@ -20,7 +20,7 @@ Show this help message and exit
 Do not print heading when listing the specified object type
 .TP
 .I   \-N, \-\-noreload
-Do not reload policy after commit
+Do not reload policy after commit, nor when recovering from an earlier failed commit at the start of the transaction
 .TP
 .I   \-S STORE, \-\-store STORE
 Select an alternate SELinux Policy Store to manage
-- 
2.56.1

