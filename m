Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933231;
	b=4l/C8uAdztq7nbyzUAVXOzr8huThRdcAU3go3gtS+BrROEv0m4ebL3qV/6oKpgdla0xj
	 R5iJU81p9i/e1CPhCvY3cgr+efPkqBqEcrGcT/dDI7CTGIZB0w9/xSS0L2Kz4/yfQuDlU
	 ubmITFwMUxAr/D0+X1J2PKS8TmNCeuQ2uegjoQ7EdjcvKOeZvD0Y+qvXIpsDxNkXFxCgB
	 MNOrZWHuRIgCUnPUCwPUJYuLtXWsjcusm1ccAJQQbH6JKDyV4AOpKlSs+XBn5CUksPazh
	 rmUgSuFK6mzQg4I1oO3BNgLXy9NSieiOfnCwrdrOq3duAR9bS+Ic4kNl74dZB9RjGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQJl9nYAjB+qWtumJtjCZMYQ6Bu6pjQB9Q4ZzEMn2iE=;
	b=PjRscP5Kyj7eeztVgrfYWkMLnVyF+0Tg10zqFungT/ls9Et6/AMBMDjmX4GiM4NLAGK0
	 6Qnd9F8B0bktjKP9R2ujv7MyHFlj+GyCxigijqga2EiQVhCRVr/Y8VAjE+NwwkTYwRc/1
	 Jcqk1XQ2M8TnApLQiITDFX1YH1qd2SjQiWAgQAxI3R8V3C7aFIxTe5LXDL0VVG416WmkO
	 qZjnj0F40RnuMO+TD3RNIOA8URo2bBTevVxqaD/vAyBwWNsWkbDOVXuvCjsiKGo7DyWbN
	 DYKr4tDO2OjRtYZiLauYtC802Nkp6+fBbjwYKdJVzV8dypJS8MmMGsdiN4Lq+ht6icg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQouJziE;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBAE606A329
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBAE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQouJziE
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921ddd1c983so2437626d6.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933226; x=1797538026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQJl9nYAjB+qWtumJtjCZMYQ6Bu6pjQB9Q4ZzEMn2iE=;
        b=RQouJziE/20WNhXMj+ced+xC1u7l6G3FeMvYVe7oRWmjqRl1xpfRnZJpVkDpXQG6AN
         30mIzKMKMpSWllUkgKdGL3mj7jotmDOfiLIhcEwafFw4l0ZSIfjDRGc3HX1tnvI3a296
         VduBHXPsa71QZ8FiFz0DiPduggs6XjPh4WAiz4W+wNNSYClEuOJWTONqop8q2xN2Gzpo
         iDm+oH5dqWr9Nx0dDhwiEwt/CfwkO0Qp0fnlnaDvDaLpTpFiRmElzR3NS16plTQ7ZdCI
         B7E7Xj68xQPrf/temmcT6bEBIXEthkeMlrrewKry1DjMkUFdEWoNnEl9NMJzs8KdApS/
         /G0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933226; x=1797538026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQJl9nYAjB+qWtumJtjCZMYQ6Bu6pjQB9Q4ZzEMn2iE=;
        b=QTAb8aLqCTRJDsFfkE/MFLwxND48mdoomjSfr9g0L/ioiyU/iMCjABnmMUzUkmpH3O
         OobLLd6ymZiCfdJ23i3/AMn4L+s/60JPJV/x1cji92ihcanRPsJlO4AeZm2Pk921WCWp
         mCno20v3LOiYmOruNxFwrAlXbgJa9zQ8fTampZWIrfWXXTmoZb4se+LvN9f/yupNTwDK
         9qN7XYVhLwqsQbPQpL8pqyqKX/qxB9IltbDVRPOFtYHIJLRQrFB5v6zn8C3YOvIHM9oo
         w7gkv0HT+fSJ0Q/AaQVBGzyfkuH+/O3UcfzYXp/JCgYtzj5Wb/HqhfsFt7sMSKq+a3o6
         KZQQ==
X-Gm-Message-State: AB4q+uHZdKSvsqLTToZGCVoX8U+APVwfVCZdj4+94gjeh2SOcn2lAD7p
	TIpDCa+ft6ZCoTBwolS4TD4W/b76UXkMxBGx4AnRvU7qlhZhSkacwaljNZLvZGkb
X-Gm-Gg: AZFdTZdIW+BnFRmgmWgETPZtSC6+VOt2jKY/yP5m4egSLUjVEMEa9SC+KGGiScOnzAu
	iLu07nFAiEd02E5K/ZY8JJ/CoA8FQoIjD9KfBm4TfAGZjQiI9dNnyzYRtIOq4vtp/QhAu2rgaPJ
	AM05M/d+/OAe8bPbw5R6dvHa+Fm55HE/RGsl84hM5jbjM1JwFgEfnxZdciFElolpYfdrgHan3Xk
	z7kAvscCcrmes1VvnzBuXU/Uw1tOmREoVJB5CGhht/whVlGnQwMZ67y/74U08cAZViLJJ0U+A11
	PRfi9WF15+XnLa9NOmhRH44UikVL5MAQr5rAhw4pt+O9nuIoXwZeKsEy+zsqtlqSEmum2VXsyGD
	I2g5yxQa2+pmFgKfQHtxHw53nKucoO6TFrSh1MVU0TLl+DYyMivFY78Ya05azddQ2gUzrn9Wd11
	xbexBJ/iD7Rn157LO6ekt/uzIxeBWAL6Kt71PDRJUIOLx6+/9J12aPKH4yHohDiPjd9DyV4qW6C
	Khe4Oq69K+FY6fn6Pe2dyDkC0XGoHDhNPbirQv55xyLtWEVNmVr8pM4qm0Nnvgi8cJnbZPD/tdB
	iONbGuYD6ssxJRCrQJcMmTBfLZcFG+oN9acfciIwnSvdxlRnuMbYLr9mie/JuqUW56Mq5KSFljj
	hS0feuBqCUAkdib1aKWHgXQIZiI6xHqV2rtDQaMnASSHjmLVxQypnszAI5TK6x7TpvwdteRZfGa
	sIORG/NIJRrWPAUWuvOEr5zjEzkWHt4u7r5XoqnPxOlKu+0w==
X-Received: by 2002:a05:6214:570c:b0:921:7f88:9afb with SMTP id 6a1803df08f44-923e58c6cb3mr2556196d6.43.1796933226357;
        Thu, 10 Dec 2026 12:07:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3e8f3fdsm2927626d6.10.2026.12.10.12.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:07:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] chcat: check login ranges before applying category changes
Date: Thu, 10 Dec 2026 15:06:50 -0500
Message-ID: <20261210200650.28010-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210200650.28010-1-stephen.smalley.work@gmail.com>
References: <20261210200650.28010-1-stephen.smalley.work@gmail.com>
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
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

