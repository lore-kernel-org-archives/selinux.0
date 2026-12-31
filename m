Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742538;
	b=zOg8zYnyQibK9nfTKRgsv4dIX/n9+ozT6HCyjMcQZAuQ8fJsUt36zvkg8UEthfq3UYQt
	 v9Hri/qpftIWaRjKTRiv9G1NqttfGhJuauExcSHyWHssiKvRkLkunO2+VbduUZDr1ivja
	 ULohhQcYXqckg6dP6ZDuncSTM91basZv79r7xSMUMALMeVgeraglAXUG42n6U/jg14KY3
	 eJjDiodXI7wSHQOmue8dPPk6Gl16OMxS1kcsKXRbT/RuH1+QCI6tRhsRE7zVGBgNbDkaC
	 frjwyqN2VKCmavHxCcpIkPfYbC1eP1+TFk35ZMAQ6EvvYhpQaylqtYgS1zvV6UK9BRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zmHJCBoPbDQyiZJn3qZatShEKJvIUNKMuTIAkNuPk5Y=;
	b=rmFuviDSUd4HZkCmJ3KB54A7LF5jZZFvbO4+pOfVm8q2L3rvjDubCajgPMsXGzSaxRKr
	 PjOyHqaH5las/3dPyrQSxqxTfekjkaVBF89sydzwoESualAfUtpIi3b3KJu0lzlkHKkgw
	 TR6UXd357crKGSkPnMBSY9MPXk1uLwB32BK25ji2JlhWnbn1oMAwbDC3o/Lo7tH2IRP9T
	 k62/BnNoOuTo2N5CADduShUUftCXI+E8HhBoZtffPMohoCQjOEprSxHc5avbnQKEUbCsh
	 0SkO+pqdXrKpxjPlw/7iQd7MUzx7mX8n52wp8t1QaKUY1IReC8d/gDxsH/8rsOtfaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97RLVGM;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C13606A683
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C13606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97RLVGM
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5607159eb85so102403111cf.3
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742537; x=1799347337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmHJCBoPbDQyiZJn3qZatShEKJvIUNKMuTIAkNuPk5Y=;
        b=M97RLVGMWR1pJUJUibxY8+efJqBH8cplOVY+lH6vZD2W5fZsKLw2HF11GrpgoqKONm
         PKg1RwDqxRopuEMuJJdz2PJm4/7zlLJVs91V3WCv+t9zj8SqhfYuj5tikuYEHcvQtKAY
         tuUa4UlCplqg0ZkXuY8JzuQv+zToi2xsMcuCJ78hh7pHplcRlKHrQTebqvCeEUhn6Arj
         Rk7JJLJL4eM2/ZwEx17kI0D7GcOZ5LjqwOpq4BwDXO7UeBdfORMO+XF6Nwv3oXvPT4QI
         kNdypBK0oNjPWXyc+FYR/0cizz4tB7my01ZHkP3rbjqOVPHEqLvTC3oKNSuod79Q1s8y
         x3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742537; x=1799347337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmHJCBoPbDQyiZJn3qZatShEKJvIUNKMuTIAkNuPk5Y=;
        b=WWF9TfiK7cHJpbyx2xRZ5+nmnnyMq37l2LdB/wOgd8jPOEJJN0T2s6TYttWhE+vlKp
         fHsDgr3n4ezzUxMPZM7oM+GryDvOBw01EngRk+iylmwG1wP8sTKkL/jyg7LXZjlJVHfo
         r1pWgqLj3lZHT5wCD4tPfmFbwI5wNRgZUNUPq0Xp3xDuvhMSWx2r541R+BiIUPYdeR+J
         hzfnihDyi44DzSJ1cfK6TOTle9cqRlez9WtzL5ywPSvwvEW4gs+AtCQ/hrjyRijhO1jE
         0rPGzrOu1+ScrKDv+zjqp3gvYkRt6j/SctpPW17DFkhOp6bG7mAut3BTd8ezc8MxNOzg
         HuJw==
X-Gm-Message-State: AB4q+uEqvPVdh/0ftgcm4v8l8C9mCT5Lw+SE9JXVsRgM7nKqBm8ogTiN
	dEXtuwUSIF3qv6qJqSj9G8FboSzP1T8LcUZFodo5Z/tkQxYHjcjXcfZswIdMcFNw
X-Gm-Gg: AZFdTZdyT6EYhY/S/rfAxxVUwR1dkBK3mCPE9ViJApge5HpFPuvyXdPc8uF2M40Gt1l
	W0DXr9OOFpm0kId/QOoaCtvTKDwUwCSEB48PKsp/4qtcJs2AKIoqg9oO+WbbBFDVQ+Q4BMX3kVC
	GTxLTBLp8xZEU9Ycng5WX4DZKDrclCxgpmKTVgiTuFn+5ZfDbtSqA93/dXEC3rBo9AAQTIrzry3
	BEemO9rAbDV60jMNpVJHTQrLxIaFnU87dJq8bA6vPQ3VN98/EGHdb0XSTob3td59aCt94NccdP7
	Ss9eh7KzvNCWRRl3dsjLtzYwbNEjpDBfdng3+FMltqstgaf3S30KAU3yGm86U+dBahVIBfzmKud
	gO1JjQJ1IwY9X/SNAFl0JT21HkuuACTPBJWDe9cAdNTD0hR5xbQ4SHLJ7If2yGLDUNkxMe0e4VS
	5kPZJiYReq7/X4hs1kcdEM/rvuAyGSMgWu4qqSLIAMW3eMCl834Er047JWFHPxTj3assrxWUfyn
	NVMuwLsXOy89mPnKnK7HmOvpQAl1od9zQGJkjTDojlH7E7zoVggXvMu93fADlj2auehXr9YDFJC
	jdTUDPD13buvP7jdPbZUBgIjUK6jPw4DvRPWrFI4x/PNIUcQtKkYJWpsVT7OKGs9JOFIxjLtXjD
	H1hrpxiWdenFD8fmcUgzENpTWn/yNYbMbo1jSBsWuzx4ui4qLWZwAr5FlR0UZ//bBSdtLRt/td5
	XSbNzraU//h+ZveM+Sh9ExXlAXkinrci4N/CasHwGog3721iYXoujHCUl/4k+intKLkbxQ
X-Received: by 2002:ac8:5a41:0:b0:535:87c3:79e5 with SMTP id d75a77b69052e-5608f4fc702mr455112811cf.39.1798742537059;
        Thu, 31 Dec 2026 10:42:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm300041981cf.7.2026.12.31.10.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 4/5] libselinux: do not take SELinux for disabled when memory is short
Date: Thu, 31 Dec 2026 13:41:13 -0500
Message-ID: <20261231184115.536711-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
References: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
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

The constructor of the library stores the mount point of selinuxfs with
set_selinuxmnt(), which keeps a copy from strdup().  A NULL selinux_mnt
is how the library represents a system without SELinux, so when that
one allocation fails the process takes SELinux to be disabled for the
rest of its life, without an error: is_selinux_enabled() returns 0,
selinux_check_access() and selinux_check_passwd_access() allow, and
setexecfilecon() does nothing.  With a strdup() that fails for the
mount point preloaded on an enforcing host:

    $ getenforce
    Enforcing
    $ LD_PRELOAD=./nomem.so getenforce
    Disabled

Resource limits are kept across execve(), so the caller of a program
can bring this about.

selinux_mnt is exported and has to hold memory from malloc(), because
every copy of the library in a process frees it: commit a68b4e52e113
("libselinux: do not abort at exit with two copies of the library
loaded") took back a fix that pointed it at static storage.

So leave selinux_mnt NULL when the copy cannot be allocated, and have
the library use the path itself: when set_selinuxmnt() is called for
/sys/fs/selinux, the only mount point that the library sets, and there
is no memory for the copy, the functions of the library go on with
/sys/fs/selinux.  They read the mount point through selinuxfs_path()
now.  fini_selinuxmnt() ends that as it clears selinux_mnt.

Not changed: another mount point that an application sets is still
lost when its copy cannot be allocated, and a program that reads
selinux_mnt itself, as avcstat and sestatus do, finds NULL.

Reference: ANT-2026-P8W8Y87B
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/booleans.c               | 23 +++++++-----
 libselinux/src/canonicalize_context.c   |  4 +-
 libselinux/src/check_context.c          |  4 +-
 libselinux/src/checkreqprot.c           |  4 +-
 libselinux/src/compute_av.c             |  4 +-
 libselinux/src/compute_create.c         |  4 +-
 libselinux/src/compute_member.c         |  4 +-
 libselinux/src/compute_relabel.c        |  4 +-
 libselinux/src/compute_user.c           |  4 +-
 libselinux/src/deny_unknown.c           |  4 +-
 libselinux/src/disable.c                |  4 +-
 libselinux/src/enabled.c                |  8 ++--
 libselinux/src/get_initial_context.c    |  4 +-
 libselinux/src/getenforce.c             |  4 +-
 libselinux/src/init.c                   | 13 ++++++-
 libselinux/src/load_policy.c            |  8 ++--
 libselinux/src/policy.h                 | 13 +++++++
 libselinux/src/policyvers.c             |  4 +-
 libselinux/src/reject_unknown.c         |  4 +-
 libselinux/src/selinux_config.c         |  4 +-
 libselinux/src/sestatus.c               |  4 +-
 libselinux/src/setenforce.c             |  4 +-
 libselinux/src/stringrep.c              |  4 +-
 libselinux/src/validatetrans.c          |  4 +-
 libselinux/tests/test_selinuxmnt_heap.c | 50 +++++++++++++++++++++++++
 25 files changed, 134 insertions(+), 57 deletions(-)

diff --git a/libselinux/src/booleans.c b/libselinux/src/booleans.c
index 466ad47c645b..c3553e56284c 100644
--- a/libselinux/src/booleans.c
+++ b/libselinux/src/booleans.c
@@ -46,12 +46,12 @@ int security_get_boolean_names(char ***names, int *len)
 		errno = EINVAL;
 		return -1;
 	}
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s%s", selinux_mnt, SELINUX_BOOL_DIR);
+	snprintf(path, sizeof path, "%s%s", selinuxfs_path(), SELINUX_BOOL_DIR);
 	*len = scandir(path, &namelist, &filename_select, alphasort);
 	if (*len < 0) {
 		return -1;
@@ -164,12 +164,13 @@ static int bool_open(const char *name, int flag)
 	}
 
 	/* note the 'sizeof' gets us enough room for the '\0' */
-	len = strlen(name) + strlen(selinux_mnt) + sizeof(SELINUX_BOOL_DIR);
+	len = strlen(name) + strlen(selinuxfs_path()) +
+	      sizeof(SELINUX_BOOL_DIR);
 	fname = malloc(sizeof(char) * len);
 	if (!fname)
 		return -1;
 
-	ret = snprintf(fname, len, "%s%s%s", selinux_mnt, SELINUX_BOOL_DIR,
+	ret = snprintf(fname, len, "%s%s%s", selinuxfs_path(), SELINUX_BOOL_DIR,
 		       name);
 	if (ret < 0 || (size_t)ret >= len)
 		goto out;
@@ -183,13 +184,14 @@ static int bool_open(const char *name, int flag)
 		goto out;
 
 	/* note the 'sizeof' gets us enough room for the '\0' */
-	len = strlen(alt_name) + strlen(selinux_mnt) + sizeof(SELINUX_BOOL_DIR);
+	len = strlen(alt_name) + strlen(selinuxfs_path()) +
+	      sizeof(SELINUX_BOOL_DIR);
 	ptr = realloc(fname, len);
 	if (!ptr)
 		goto out;
 	fname = ptr;
 
-	ret = snprintf(fname, len, "%s%s%s", selinux_mnt, SELINUX_BOOL_DIR,
+	ret = snprintf(fname, len, "%s%s%s", selinuxfs_path(), SELINUX_BOOL_DIR,
 		       alt_name);
 	if (ret < 0 || (size_t)ret >= len)
 		goto out;
@@ -208,7 +210,7 @@ static int get_bool_value(const char *name, char **buf)
 	int fd, len;
 	int errno_tmp;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -274,7 +276,7 @@ int security_set_boolean(const char *name, int value)
 	int fd, ret;
 	char buf[2];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -308,12 +310,13 @@ int security_commit_booleans(void)
 	char buf[2];
 	char path[PATH_MAX];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/commit_pending_bools", selinux_mnt);
+	snprintf(path, sizeof path, "%s/commit_pending_bools",
+		 selinuxfs_path());
 	fd = open(path, O_WRONLY | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/canonicalize_context.c b/libselinux/src/canonicalize_context.c
index 6e23c297cf80..e24a9ebbcb1c 100644
--- a/libselinux/src/canonicalize_context.c
+++ b/libselinux/src/canonicalize_context.c
@@ -16,12 +16,12 @@ int security_canonicalize_context_raw(const char *con, char **canoncon)
 	size_t size;
 	int fd, ret;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/context", selinux_mnt);
+	snprintf(path, sizeof path, "%s/context", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/check_context.c b/libselinux/src/check_context.c
index df807f2d9335..7a01bfefc8af 100644
--- a/libselinux/src/check_context.c
+++ b/libselinux/src/check_context.c
@@ -14,12 +14,12 @@ int security_check_context_raw(const char *con)
 	char path[PATH_MAX];
 	int fd, ret;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/context", selinux_mnt);
+	snprintf(path, sizeof path, "%s/context", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/checkreqprot.c b/libselinux/src/checkreqprot.c
index bb79bb5dcd17..c5a578643e66 100644
--- a/libselinux/src/checkreqprot.c
+++ b/libselinux/src/checkreqprot.c
@@ -15,12 +15,12 @@ int security_get_checkreqprot(void)
 	char path[PATH_MAX];
 	char buf[20];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof(path), "%s/checkreqprot", selinux_mnt);
+	snprintf(path, sizeof(path), "%s/checkreqprot", selinuxfs_path());
 	fd = open(path, O_RDONLY | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/compute_av.c b/libselinux/src/compute_av.c
index 9cc1c4968592..92d604210b85 100644
--- a/libselinux/src/compute_av.c
+++ b/libselinux/src/compute_av.c
@@ -21,7 +21,7 @@ int security_compute_av_flags_raw(const char *scon, const char *tcon,
 	int fd, ret;
 	security_class_t kclass;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -29,7 +29,7 @@ int security_compute_av_flags_raw(const char *scon, const char *tcon,
 	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
 		return -1;
 
-	snprintf(path, sizeof path, "%s/access", selinux_mnt);
+	snprintf(path, sizeof path, "%s/access", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/compute_create.c b/libselinux/src/compute_create.c
index bf7045d22e2a..e56e6a37e966 100644
--- a/libselinux/src/compute_create.c
+++ b/libselinux/src/compute_create.c
@@ -57,7 +57,7 @@ int security_compute_create_name_raw(const char *scon, const char *tcon,
 	size_t size;
 	int fd, ret, len;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -65,7 +65,7 @@ int security_compute_create_name_raw(const char *scon, const char *tcon,
 	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
 		return -1;
 
-	snprintf(path, sizeof path, "%s/create", selinux_mnt);
+	snprintf(path, sizeof path, "%s/create", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/compute_member.c b/libselinux/src/compute_member.c
index dc87d7a0d661..0ad70f33b120 100644
--- a/libselinux/src/compute_member.c
+++ b/libselinux/src/compute_member.c
@@ -18,7 +18,7 @@ int security_compute_member_raw(const char *scon, const char *tcon,
 	size_t size;
 	int fd, ret;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -26,7 +26,7 @@ int security_compute_member_raw(const char *scon, const char *tcon,
 	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
 		return -1;
 
-	snprintf(path, sizeof path, "%s/member", selinux_mnt);
+	snprintf(path, sizeof path, "%s/member", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/compute_relabel.c b/libselinux/src/compute_relabel.c
index 54aa9147b0b7..3d5dacdf680d 100644
--- a/libselinux/src/compute_relabel.c
+++ b/libselinux/src/compute_relabel.c
@@ -18,7 +18,7 @@ int security_compute_relabel_raw(const char *scon, const char *tcon,
 	size_t size;
 	int fd, ret;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -26,7 +26,7 @@ int security_compute_relabel_raw(const char *scon, const char *tcon,
 	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
 		return -1;
 
-	snprintf(path, sizeof path, "%s/relabel", selinux_mnt);
+	snprintf(path, sizeof path, "%s/relabel", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/compute_user.c b/libselinux/src/compute_user.c
index 0ba263d65670..524a8883f514 100644
--- a/libselinux/src/compute_user.c
+++ b/libselinux/src/compute_user.c
@@ -19,7 +19,7 @@ int security_compute_user_raw(const char *scon, const char *user, char ***con)
 	int fd, ret;
 	unsigned int i, nel;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -31,7 +31,7 @@ int security_compute_user_raw(const char *scon, const char *user, char ***con)
 		SELINUX_WARNING,
 		"Direct use of security_compute_user() is deprecated, switch to get_ordered_context_list()\n");
 
-	snprintf(path, sizeof path, "%s/user", selinux_mnt);
+	snprintf(path, sizeof path, "%s/user", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/deny_unknown.c b/libselinux/src/deny_unknown.c
index 0b89680ab0b5..f5cbbf36f0b9 100644
--- a/libselinux/src/deny_unknown.c
+++ b/libselinux/src/deny_unknown.c
@@ -15,12 +15,12 @@ int security_deny_unknown(void)
 	char path[PATH_MAX];
 	char buf[20];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof(path), "%s/deny_unknown", selinux_mnt);
+	snprintf(path, sizeof(path), "%s/deny_unknown", selinuxfs_path());
 	fd = open(path, O_RDONLY | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/disable.c b/libselinux/src/disable.c
index b8a57ded8683..1160792ec0d4 100644
--- a/libselinux/src/disable.c
+++ b/libselinux/src/disable.c
@@ -15,12 +15,12 @@ int security_disable(void)
 	char path[PATH_MAX];
 	char buf[20];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/disable", selinux_mnt);
+	snprintf(path, sizeof path, "%s/disable", selinuxfs_path());
 	fd = open(path, O_WRONLY | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/enabled.c b/libselinux/src/enabled.c
index f6152eb3501d..65dd37d99034 100644
--- a/libselinux/src/enabled.c
+++ b/libselinux/src/enabled.c
@@ -14,9 +14,9 @@ int is_selinux_enabled(void)
  	 * will assume that if a selinux file system is mounted, then
  	 * selinux is enabled. */
 #ifdef ANDROID
-	return (selinux_mnt ? 1 : 0);
+	return (selinuxfs_path() ? 1 : 0);
 #else
-	return (selinux_mnt && has_selinux_config);
+	return (selinuxfs_path() && has_selinux_config);
 #endif
 }
 
@@ -30,10 +30,10 @@ int is_selinux_mls_enabled(void)
 	char buf[20], path[PATH_MAX];
 	int fd, ret, enabled = 0;
 
-	if (!selinux_mnt)
+	if (!selinuxfs_path())
 		return enabled;
 
-	snprintf(path, sizeof path, "%s/mls", selinux_mnt);
+	snprintf(path, sizeof path, "%s/mls", selinuxfs_path());
 	fd = open(path, O_RDONLY | O_CLOEXEC);
 	if (fd < 0)
 		return enabled;
diff --git a/libselinux/src/get_initial_context.c b/libselinux/src/get_initial_context.c
index b0ced03931d0..f0dc8e8e039a 100644
--- a/libselinux/src/get_initial_context.c
+++ b/libselinux/src/get_initial_context.c
@@ -18,7 +18,7 @@ int security_get_initial_context_raw(const char *name, char **con)
 	size_t size;
 	int fd, ret;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -28,7 +28,7 @@ int security_get_initial_context_raw(const char *name, char **con)
 		return -1;
 	}
 
-	ret = snprintf(path, sizeof path, "%s%s%s", selinux_mnt,
+	ret = snprintf(path, sizeof path, "%s%s%s", selinuxfs_path(),
 		       SELINUX_INITCON_DIR, name);
 	if (ret < 0 || (size_t)ret >= sizeof path) {
 		errno = EOVERFLOW;
diff --git a/libselinux/src/getenforce.c b/libselinux/src/getenforce.c
index ab82eaae9784..ff4c753a356a 100644
--- a/libselinux/src/getenforce.c
+++ b/libselinux/src/getenforce.c
@@ -15,12 +15,12 @@ int security_getenforce(void)
 	char path[PATH_MAX];
 	char buf[20];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/enforce", selinux_mnt);
+	snprintf(path, sizeof path, "%s/enforce", selinuxfs_path());
 	fd = open(path, O_RDONLY | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/init.c b/libselinux/src/init.c
index 1111d9da64e1..cf82fb6121ae 100644
--- a/libselinux/src/init.c
+++ b/libselinux/src/init.c
@@ -17,6 +17,7 @@
 #include "setrans_internal.h"
 
 char *selinux_mnt = NULL;
+const char *selinux_mnt_default = NULL;
 size_t selinux_page_size = 0;
 
 int has_selinux_config = 0;
@@ -81,7 +82,7 @@ int selinuxfs_exists(void)
 
 static void init_selinuxmnt(void)
 {
-	if (selinux_mnt)
+	if (selinuxfs_path())
 		return;
 
 	if (verify_selinuxmnt(SELINUXMNT) == 0)
@@ -92,6 +93,7 @@ void fini_selinuxmnt(void)
 {
 	free(selinux_mnt);
 	selinux_mnt = NULL;
+	selinux_mnt_default = NULL;
 }
 
 /*
@@ -99,10 +101,19 @@ void fini_selinuxmnt(void)
  * same pointer, and each of them frees it in fini_selinuxmnt(): a program
  * linked with libselinux.a that also loads libselinux.so has two.  It must
  * therefore only ever hold memory from malloc().
+ *
+ * A NULL selinux_mnt stands for a system without SELinux. If the copy of the
+ * usual mount point cannot be allocated, which the caller of a program can
+ * bring about with its resource limits, the library goes on with that path
+ * itself, see selinuxfs_path().
  */
 void set_selinuxmnt(const char *mnt)
 {
 	selinux_mnt = strdup(mnt);
+	if (!selinux_mnt && !strcmp(mnt, SELINUXMNT))
+		selinux_mnt_default = SELINUXMNT;
+	else
+		selinux_mnt_default = NULL;
 }
 
 static void init_lib(void) __attribute__((constructor));
diff --git a/libselinux/src/load_policy.c b/libselinux/src/load_policy.c
index ec3534931db7..cdb5f45dbc00 100644
--- a/libselinux/src/load_policy.c
+++ b/libselinux/src/load_policy.c
@@ -29,12 +29,12 @@ int security_load_policy(const void *data, size_t len)
 	char path[PATH_MAX];
 	int fd, ret;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/load", selinux_mnt);
+	snprintf(path, sizeof path, "%s/load", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
@@ -369,7 +369,7 @@ int selinux_init_load_policy(int *enforce)
 		IGNORE_DEPRECATED_DECLARATION_END
 		if (rc == 0) {
 			/* Successfully disabled, so umount selinuxfs too. */
-			umount(selinux_mnt);
+			umount(selinuxfs_path());
 			fini_selinuxmnt();
 			goto noload;
 		} else {
@@ -402,7 +402,7 @@ int selinux_init_load_policy(int *enforce)
 	}
 
 	if (seconfig == -1) {
-		umount(selinux_mnt);
+		umount(selinuxfs_path());
 		fini_selinuxmnt();
 		goto noload;
 	}
diff --git a/libselinux/src/policy.h b/libselinux/src/policy.h
index 0ac599a41161..56620027e245 100644
--- a/libselinux/src/policy.h
+++ b/libselinux/src/policy.h
@@ -26,6 +26,19 @@
 /* selinuxfs mount point */
 extern char *selinux_mnt;
 
+/*
+ * SELINUXMNT while selinuxfs is mounted there and no copy of that path could
+ * be allocated for selinux_mnt, NULL otherwise. selinux_mnt itself only ever
+ * holds memory from malloc(), see set_selinuxmnt().
+ */
+extern const char *selinux_mnt_default;
+
+/* Where selinuxfs is mounted, NULL if SELinux is disabled. */
+static inline const char *selinuxfs_path(void)
+{
+	return selinux_mnt ? selinux_mnt : selinux_mnt_default;
+}
+
 #define FILECONTEXTS "/etc/security/selinux/file_contexts"
 
 #define DEFAULT_POLICY_VERSION 15
diff --git a/libselinux/src/policyvers.c b/libselinux/src/policyvers.c
index 78cd64da30d1..77b735f245cb 100644
--- a/libselinux/src/policyvers.c
+++ b/libselinux/src/policyvers.c
@@ -16,12 +16,12 @@ int security_policyvers(void)
 	char buf[20];
 	unsigned vers = DEFAULT_POLICY_VERSION;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/policyvers", selinux_mnt);
+	snprintf(path, sizeof path, "%s/policyvers", selinuxfs_path());
 	fd = open(path, O_RDONLY | O_CLOEXEC);
 	if (fd < 0) {
 		if (errno == ENOENT)
diff --git a/libselinux/src/reject_unknown.c b/libselinux/src/reject_unknown.c
index 1bccb081f178..abe20a1851da 100644
--- a/libselinux/src/reject_unknown.c
+++ b/libselinux/src/reject_unknown.c
@@ -15,12 +15,12 @@ int security_reject_unknown(void)
 	char path[PATH_MAX];
 	char buf[20];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof(path), "%s/reject_unknown", selinux_mnt);
+	snprintf(path, sizeof(path), "%s/reject_unknown", selinuxfs_path());
 	fd = open(path, O_RDONLY | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/selinux_config.c b/libselinux/src/selinux_config.c
index 331af1eca505..df9b89762c63 100644
--- a/libselinux/src/selinux_config.c
+++ b/libselinux/src/selinux_config.c
@@ -394,9 +394,9 @@ const char *selinux_current_policy_path(void)
 	unsigned int i;
 	static char policy_path[PATH_MAX];
 
-	if (selinux_mnt) {
+	if (selinuxfs_path()) {
 		snprintf(policy_path, sizeof(policy_path), "%s/policy",
-			 selinux_mnt);
+			 selinuxfs_path());
 		if (access(policy_path, F_OK) == 0) {
 			return policy_path;
 		}
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 4edf7eaa70ea..05893f79d789 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -363,7 +363,7 @@ int selinux_status_open(int fallback)
 		return (selinux_status == MAP_FAILED) ? 1 : 0;
 	}
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
@@ -372,7 +372,7 @@ int selinux_status_open(int fallback)
 	if (pagesize < 0)
 		return -1;
 
-	snprintf(path, sizeof(path), "%s/status", selinux_mnt);
+	snprintf(path, sizeof(path), "%s/status", selinuxfs_path());
 	fd = open(path, O_RDONLY | O_CLOEXEC);
 	if (fd < 0)
 		goto error;
diff --git a/libselinux/src/setenforce.c b/libselinux/src/setenforce.c
index 856dd46cc6dc..0bc80661c446 100644
--- a/libselinux/src/setenforce.c
+++ b/libselinux/src/setenforce.c
@@ -15,12 +15,12 @@ int security_setenforce(int value)
 	char path[PATH_MAX];
 	char buf[20];
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = ENOENT;
 		return -1;
 	}
 
-	snprintf(path, sizeof path, "%s/enforce", selinux_mnt);
+	snprintf(path, sizeof path, "%s/enforce", selinuxfs_path());
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
 		return -1;
diff --git a/libselinux/src/stringrep.c b/libselinux/src/stringrep.c
index 715e1dc27cb1..e8c6a7fc6dff 100644
--- a/libselinux/src/stringrep.c
+++ b/libselinux/src/stringrep.c
@@ -135,7 +135,7 @@ static int read_class(const char *s, struct discover_class_node *node)
 	 * pathname does, not read permission. A kernel without O_PATH
 	 * ignores it; one that has it may not have fstat() for it yet.
 	 */
-	root_fd = open(selinux_mnt, O_PATH | O_DIRECTORY | O_CLOEXEC);
+	root_fd = open(selinuxfs_path(), O_PATH | O_DIRECTORY | O_CLOEXEC);
 	if (root_fd < 0)
 		goto unknown;
 
@@ -300,7 +300,7 @@ static struct discover_class_node *discover_class(const char *s)
 	 * define the class. Any other value means that the lookup itself
 	 * failed, and callers must not treat the class as unknown.
 	 */
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		errno = EINVAL;
 		return NULL;
 	}
diff --git a/libselinux/src/validatetrans.c b/libselinux/src/validatetrans.c
index 9d3250b6a7b8..283729b1d11c 100644
--- a/libselinux/src/validatetrans.c
+++ b/libselinux/src/validatetrans.c
@@ -20,7 +20,7 @@ int security_validatetrans_raw(const char *scon, const char *tcon,
 	int fd, ret = -1;
 	errno = ENOENT;
 
-	if (!selinux_mnt) {
+	if (!selinuxfs_path()) {
 		return -1;
 	}
 
@@ -28,7 +28,7 @@ int security_validatetrans_raw(const char *scon, const char *tcon,
 	    raw_context_check(newcon) < 0)
 		return -1;
 
-	snprintf(path, sizeof path, "%s/validatetrans", selinux_mnt);
+	snprintf(path, sizeof path, "%s/validatetrans", selinuxfs_path());
 	fd = open(path, O_WRONLY | O_CLOEXEC);
 	if (fd < 0) {
 		return -1;
diff --git a/libselinux/tests/test_selinuxmnt_heap.c b/libselinux/tests/test_selinuxmnt_heap.c
index a696278f6c2b..e70b02c6bb66 100644
--- a/libselinux/tests/test_selinuxmnt_heap.c
+++ b/libselinux/tests/test_selinuxmnt_heap.c
@@ -7,6 +7,7 @@
 #include <selinux/selinux.h>
 
 #include "policy.h"
+#include "selinux_internal.h"
 
 /*
  * selinux_mnt is an exported variable.  A process that holds two copies of
@@ -14,15 +15,22 @@
  * libselinux.so, has one selinux_mnt for both, and the destructor of each
  * copy passes it to free().  Whatever one copy stores there must be memory
  * that another copy, of this or of an earlier release, may free.
+ *
+ * A NULL selinux_mnt stands for a system without SELinux.  When there is no
+ * memory for the copy of the usual mount point, selinux_mnt stays NULL and
+ * the library itself still takes selinuxfs to be mounted there.
  */
 
 static char *heap_copy;
 static unsigned int copies, released, bad_frees;
+static int no_memory;
 
 char *__real_strdup(const char *text);
 char *__wrap_strdup(const char *text);
 char *__wrap_strdup(const char *text)
 {
+	if (no_memory)
+		return NULL;
 	heap_copy = __real_strdup(text);
 	copies++;
 	return heap_copy;
@@ -60,6 +68,17 @@ static void check_set(const char *mnt)
 	assert(!strcmp(selinux_mnt, mnt));
 }
 
+/* set_selinuxmnt() when the copy of the path cannot be allocated */
+static void set_without_memory(const char *mnt)
+{
+	unsigned int before = copies;
+
+	no_memory = 1;
+	set_selinuxmnt(mnt);
+	no_memory = 0;
+	assert(copies == before && selinux_mnt == NULL);
+}
+
 static void check_released(unsigned int expected)
 {
 	assert(selinux_mnt == NULL && heap_copy == NULL);
@@ -94,6 +113,37 @@ int main(void)
 	check_released(++expected);
 	cases++;
 
+	/*
+	 * No memory for the usual mount point: nothing that could be freed is
+	 * stored, SELinux is not taken to be disabled, and the end of another
+	 * copy of the library does not change that.
+	 */
+	assert(selinuxfs_path() == NULL && is_selinux_enabled() == 0);
+	set_without_memory(SELINUXMNT);
+	assert(selinuxfs_path() && !strcmp(selinuxfs_path(), SELINUXMNT));
+	assert(is_selinux_enabled() == has_selinux_config);
+	other_copy_fini();
+	assert(selinuxfs_path() && !strcmp(selinuxfs_path(), SELINUXMNT));
+	fini_selinuxmnt();
+	assert(selinuxfs_path() == NULL && is_selinux_enabled() == 0);
+	check_released(expected);
+	cases++;
+
+	/* A copy that can be allocated later is the one that is used. */
+	set_without_memory(SELINUXMNT);
+	check_set(SELINUXMNT);
+	assert(selinuxfs_path() == selinux_mnt);
+	fini_selinuxmnt();
+	assert(selinuxfs_path() == NULL);
+	check_released(++expected);
+	cases++;
+
+	/* Only the usual mount point is known without a copy of it. */
+	set_without_memory("/tmp/selinuxfs");
+	assert(selinuxfs_path() == NULL && is_selinux_enabled() == 0);
+	check_released(expected);
+	cases++;
+
 	printf("selinuxmnt-heap: %u cases passed\n", cases);
 	return 0;
 }
-- 
2.56.1

