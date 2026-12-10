Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920784;
	b=MpeaNYyPgSYsB++fH0IWAHm8ErI+FDvUb9ZUnWRK6QEvvLzLranbDjKu7TJ9AUDFkuMY
	 KPZpGsoU/fU0rwia+bD4RB1MqjBoluxlSOwXoNbMTdAPd1sWEwnv2ICxBvmDO+lD6BQW+
	 KTWLxo8yu1Xv662qPipwi9ZUxAorh0QHNEnQHtVnZbRcLi6cP81SQIQCHZ2cCocp2/6X5
	 Wi3CCFjmMaLkV9hrrGkzyt5AltG4mANmN1X1vINyWbIzbpeU6nCJQVJ1sUGgbsqX5drjo
	 N2lZF7VGKehnsx5wWJor//+9C9r9QZamrOkfBOmMzhCATdSMwYX5l7i7Uv3+kYVPJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=amP4QgP7A7KHH74wBhM4syilbRQFaJnTPzlQPHPVHyA=;
	b=JOoJzjztK1DICSXLgUVmuEHuWv8AzKlx0HQfMuEPiFekYxBXR6gKEcYB2bjCN6h1wal/
	 KBaht9ytcDzjZFLMFXPCHCo2edI6vHLld5lIPYzM3Nc/TtbmjSCE/uMSi5v5vGEck+H7W
	 pCZZErJ2egMf+YxTRPsUFirHCJ8N/ya6Pd8DAqHN/L8ITw4ave2y1GgXHB1uWZD6VZX//
	 bbzxn9eV2dsfgtQBAtu5XE79bQM9btGXOl/kkwfbu9Sbd/z6uaCsgK/OXPdHYXpFTNsac
	 3NMWZRjumYpzrI0GwwJuk0WSYuqvx4LlEYgs/H9JwdXsELXSK9W3Fdrwd/hhQpjrysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KC49KwoN;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBCC606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KC49KwoN
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92123f02faeso21263846d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920783; x=1797525583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amP4QgP7A7KHH74wBhM4syilbRQFaJnTPzlQPHPVHyA=;
        b=KC49KwoNN7m5nvtk3noDkPeDpAvG/xEESDPkqOIchiUKHUm2/xXDwwko6mTkngzEnr
         /x2JXZmDXmV0FGKC6A4kTPeDMNm5312yt4sm8pSWdyh6JqWKwCtuKn3eCVGGNRkMbXtr
         tTBpxK00pvc0bzKeZJpJB2cQu2cC4LAsziRaZIVO2ozVMcXsqkOrDcpj0G5nc5TVQNmS
         mi7gqYJVNJSPqRCk0r6Tl48qj6ulZwZhLQzA/h8RzpaGyIXOgWLk0JB8yluDo6y366IE
         BAxjwNe9qQWfPm1UoJCROhShSLL4sGBBvmItb5dY7WT82uvDdWVcrD9voUCla4PQC/c0
         iStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920783; x=1797525583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=amP4QgP7A7KHH74wBhM4syilbRQFaJnTPzlQPHPVHyA=;
        b=PKYTQzgvhsBnfsryUZVcjyMFpuqLfF5HIGhCq2cM/BIpzhlWrCPIrG1yvrLyryJf5k
         8GC52j+2IcZt7gGJcnt5nZHKyYE2jukwNxs9Q0pmYb1E433hR+lZAkZtIATNAedYfDA/
         mTX9PQWUu6cdo9v9HZay/9ANXTtYSiwr7eDJvp7OY9ZJgQhFiYbRTJt2k3gqoZ5fZRz+
         A6pNN18idB0Cli+g7tcuVZnkquXQNfIR77c0Gthdx46lAmHcWz1OTNGIUvWj2Lqfioeq
         SQwdmWh2Yq62GeqLJ3TXIgaVjOf3k9NB2QAcg4MTRq6wKwR/Qz4FxVZ2zkrR0WNt8225
         c4wQ==
X-Gm-Message-State: AB4q+uHBjdzQr0NKhT8QPI3tml1frzHQIbpANqKOi9VCt+AtFZCBUMq3
	NPhA2bTddH2qlE1aYgXAFVfDGb4jlNewxPomPInkO5+dUg3OPt/yzI1Cp9L/am6z
X-Gm-Gg: AZFdTZeYF3XdDWnERjKLH6bPDVDsgSBwD+UrthlZw5/v1g5r8JSQfYnA67JUNbSUwId
	QVNzFeId1OKAUW/wuNN4mXJtwtvReZK1obby4rdx6B45xnQd4xDkHW+dwcEkDVAcQ4BJ3bK2iWh
	xtxSE/+OdBeXg8wVy9tbuOuPdzNrWq8c7XgbQCBxt/3cG8LpqKUvx2YOP9ADmF+7zAm4psgPw2u
	9EmaHGNjxbOdcAIae4H/LlswTBQ0ckGEVzi48oO4ewrHyUYeMkosrBmmWyVVYzLdAeFcJ9rGWX4
	PU/Pyf2OjJK3Rwd9dmL7+PRrmvxUn79gAc9FA+Xc5k3RDbbfe4QKm6PnYx/4TnuYNGlDxbD5Arl
	rdfZFB89q6X90q9ySyTuvLu/ybyWoAllnR0OT61VLNd9KPja4VXUKhHTGNwNshoWIsqTfipTh4m
	eGQLqNzwnh9OYLjvf3nWc45fPc0Tb4nB1VnQO0bPl2HuoQ4lCOfzxWsjQi2nLXCe2wgR660v8Mn
	p0/CKYQjceIVfwJOfXrYtud69RqInvfXjxeKxmRg7xoCCVbHGuI80+uJuDz30su4IPoxwwi5rQr
	uIyUbwSMOdOJhWAyKqbKIKNw4bPrvvchjtt36vUZ0DmeCSkwg4riA9SV1K+fM4gWm8M8OMhjGgC
	eRIapsyR9Wiar45GnvGPsbPG6ymDfPDuFuNxvDC1mIGA3cRh2oFvKsNldkO27OZztoZEbxlkuTj
	9PC3YH33VBQmL1vf35xejPHKjou7Xj+hpk6WWFN1pV/040
X-Received: by 2002:a05:6214:1c4e:b0:923:dc35:bb0 with SMTP id 6a1803df08f44-923dc357a48mr21769716d6.31.1796920777964;
        Thu, 10 Dec 2026 08:39:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 02/35] chcat: check login ranges before applying category changes
Date: Thu, 10 Dec 2026 11:38:46 -0500
Message-ID: <20261210163920.26034-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Resolve the mapping and require an MLS range for each requested login
before running semanage. Keep the add or modify action with each
mapping so it follows the login rather than the previous operand.

Reference: ANT-2026-OUN3AQNP
---
 python/chcat/chcat | 76 ++++++++++++++++------------------------------
 1 file changed, 26 insertions(+), 50 deletions(-)

diff --git a/python/chcat/chcat b/python/chcat/chcat
index d901f0967840..da450e494bd7 100755
--- a/python/chcat/chcat
+++ b/python/chcat/chcat
@@ -65,21 +65,28 @@ def verify_users(users):
             error("User %s does not exist" % u)
 
 
-def chcat_user_add(newcat, users):
-    errors = 0
-    logins = seobject.loginRecords()
-    seusers = logins.get_all()
-    add_ind = 0
+def get_login_mappings(users):
+    """Resolve the entire batch before issuing any semanage commands."""
     verify_users(users)
+    seusers = seobject.loginRecords().get_all()
+    mappings = []
     for u in users:
-        if u in seusers.keys():
-            user = seusers[u]
+        if u in seusers:
+            action = "-m"
+            seuser, level = seusers[u][:2]
         else:
-            add_ind = 1
-            # No mapping of its own: start from the mapping in effect,
-            # which may be that of a %group rather than __default__.
-            user = selinux.getseuserbyname(u)[1:]
-        serange = user[1].split("-")
+            action = "-a"
+            seuser, level = selinux.getseuserbyname(u)[1:]
+        if not level:
+            errorExit(_("No MLS range is defined for login %s") % u)
+        mappings.append((u, action, seuser, level))
+    return mappings
+
+
+def chcat_user_add(newcat, users):
+    errors = 0
+    for u, action, seuser, level in get_login_mappings(users):
+        serange = level.split("-")
         cats = []
         top = ["s0"]
         if len(serange) > 1:
@@ -96,10 +103,7 @@ def chcat_user_add(newcat, users):
         else:
             new_serange = "%s-%s" % (serange[0], top[0])
 
-        if add_ind:
-            cmd = ["semanage", "login", "-a", "-r", new_serange, "-s", user[0], u]
-        else:
-            cmd = ["semanage", "login", "-m", "-r", new_serange, "-s", user[0], u]
+        cmd = ["semanage", "login", action, "-r", new_serange, "-s", seuser, u]
         try:
             subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
         except subprocess.CalledProcessError:
@@ -148,19 +152,8 @@ def chcat_add(orig, newcat, objects, login_ind):
 
 def chcat_user_remove(newcat, users):
     errors = 0
-    logins = seobject.loginRecords()
-    seusers = logins.get_all()
-    add_ind = 0
-    verify_users(users)
-    for u in users:
-        if u in seusers.keys():
-            user = seusers[u]
-        else:
-            add_ind = 1
-            # No mapping of its own: start from the mapping in effect,
-            # which may be that of a %group rather than __default__.
-            user = selinux.getseuserbyname(u)[1:]
-        serange = user[1].split("-")
+    for u, action, seuser, level in get_login_mappings(users):
+        serange = level.split("-")
         cats = []
         top = ["s0"]
         if len(serange) > 1:
@@ -177,10 +170,7 @@ def chcat_user_remove(newcat, users):
         else:
             new_serange = "%s-%s" % (serange[0], top[0])
 
-        if add_ind:
-            cmd = ["semanage", "login", "-a", "-r", new_serange, "-s", user[0], u]
-        else:
-            cmd = ["semanage", "login", "-m", "-r", new_serange, "-s", user[0], u]
+        cmd = ["semanage", "login", action, "-r", new_serange, "-s", seuser, u]
 
         try:
             subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
@@ -239,27 +229,13 @@ def chcat_remove(orig, newcat, objects, login_ind):
 
 def chcat_user_replace(newcat, users):
     errors = 0
-    logins = seobject.loginRecords()
-    seusers = logins.get_all()
-    add_ind = 0
-    verify_users(users)
-    for u in users:
-        if u in seusers.keys():
-            user = seusers[u]
-        else:
-            add_ind = 1
-            # No mapping of its own: start from the mapping in effect,
-            # which may be that of a %group rather than __default__.
-            user = selinux.getseuserbyname(u)[1:]
-        serange = user[1].split("-")
+    for u, action, seuser, level in get_login_mappings(users):
+        serange = level.split("-")
         new_serange = "%s-%s:%s" % (serange[0], newcat[0], ",".join(newcat[1:]))
         if new_serange[-1:] == ":":
             new_serange = new_serange[:-1]
 
-        if add_ind:
-            cmd = ["semanage", "login", "-a", "-r", new_serange, "-s", user[0], u]
-        else:
-            cmd = ["semanage", "login", "-m", "-r", new_serange, "-s", user[0], u]
+        cmd = ["semanage", "login", action, "-r", new_serange, "-s", seuser, u]
         try:
             subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
         except subprocess.CalledProcessError:
-- 
2.56.1

