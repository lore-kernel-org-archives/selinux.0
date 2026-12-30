Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660228;
	b=1X76U8f1csHqj7WRROiaSgtcsfgxpmPeVLU/bzMUABmhtlmU4tDmSbQzkERYqtIX9Vqp
	 ib4TYIIjRtc2yBX/qdc/6l7FpwELfvtxotuEmNQ/L2AF34FydSI61loC5BiytNeZuPmh3
	 jiHu9eaINa90gcUVSCi142REGS+llE6ktbbxIRBfv+9hoQDyrI4kihtFITPGnkUd303Fl
	 y3PoYM5FhZNKq/egD8dWvWaGPEmpOmIF52nVJ8OrhgLgLjPpL13t6oRzs3Oy2PZGy4xlB
	 qFiCRaqajniDMO6QV0duEJHqXjMZR9OOeX2+v4qc1p50YauuT75/cNYJ+KQZtiSu83Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3zN2uHwzlwW+UezGph9XpQhUzOfbdC6v3u5GCrBzYgk=;
	b=jbU/FA89rgYIPNNiUsIJTDPImteAQbPwfCs2A3EGfZ9mAsNMKk7ayGydDRIE25wqC011
	 im5A6tHvaehB1K1iUqqDPW/vMw9ix9mutJ4ro1qOXg5eZxAY04lDYNjoQqM18InXx4pxA
	 coksI4lvWLN5nAeoB+MWrizUn6Zui0C59HbyQjpl0emgxXUhkdbHCy+ArDsIE5X/R1yFd
	 aE9W1cZvaPcJF06L8XqzNZqIs30sdWu+/gSBW4NvUz6Bn2HSPgjqjVLzbHCesLHpMSsNV
	 5nxPoyW+TmY/WDVBZ33qjHxuSu+uZsi3VwdKwNBqR9L5gG0/AiqwnsC6IDGhnJnY37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQMgjtN;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D780606A688
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D780606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQMgjtN
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9248fbc20c1so65551686d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660227; x=1799265027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zN2uHwzlwW+UezGph9XpQhUzOfbdC6v3u5GCrBzYgk=;
        b=qtQMgjtNkw7LxDh7/6nEBdWjOYJO1DgOZnWcI8Q6fU5o4PKKOs3r54RiV8sRxko5tm
         OkeFHodSRouH2aDg8PKuRs9z3jsU+ff7hqv4EPXAnV4zkPiFuiAEbim4n3FTFMl8iuzO
         zz4qJDbshtx2tXQtQyPlFzx49N1cT8I6C4dYdh8jUUx8pa0/4xBh8JkUxyAxCJpzn+2s
         jWBTA0b41oE0WxG1IlybF03LvXGOowLqrwASPwuu8LgMXNRWUEa7eAwknoSrIoM0Y2wX
         upPMJ+6EExgDUbtKap8lDVjIsG8V33IbZbTeyjLuW1GvMb0Al5OLSFBn8qQD2CuJePvN
         98Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660227; x=1799265027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3zN2uHwzlwW+UezGph9XpQhUzOfbdC6v3u5GCrBzYgk=;
        b=ZAxdchOxWrwiYGQZPAxBz01ODqZkoDwPsIIrbejleOKjhTz0pAdbW0NChTQcmJCdZ8
         6ncHBKDu+HXzD0fTe10kc+QXesDhpgHTUPT3vCetF4Jh/GDaBQ9u7qzk4+HF3JwlKF8o
         aycjj50bc3JP620aWX0Zl14dRXPHSolNRVU/xPVmjZLHu9T6BqmpE4QvavU91q0zUJy0
         LVmKJr1iOff7lNlVmkEPxsgXEU5wR2iCo6YO3n8exTrkSCmzq6s4LKYsIMvHeRDL/MaW
         sVG4dVzg8bIHAwhA9T2hHAJyofl8qsq5ga4MSIM4B8QwSB8qVoizSAkfi4XVj0wezm/w
         J8iw==
X-Gm-Message-State: AB4q+uFZ6tV0Xt/b7TaF0b0JJYB4zfrvI0f6jizpUZdjVUduvFc84COt
	pIe9gAL2usaOA3c1L0x8oRepteTqv7O5srt6VmEA1841yGoUw0ukjHhN4XHayjxG
X-Gm-Gg: AZFdTZdhcwPl1anud9YrM7cGuO7CQQlQ0wdEqzr9WkdhdAm1p9j/xuAYQy49hnzeWrX
	ruTCbMefFRF8FcLljPXSpGYpAE1AvQ/Ppgq5AQXeflrcvQyBiDlZE9CsJ4dzoUXarldwKIZXWwm
	VFSY85z7ujF47g9eQlh2O0lhE6jvdDTYBka+2VxCY7slDIQALkkZAwc+klSbB73DxAlaryVtgqc
	jTrLBUJKnAzxEb9/4kv2mQKkgj4Er5ASbLQ1OEpUSXcrJZpPXCjyh48mSnWjURIRIPD6BJjfGdW
	F0RgK03erkoQTob9yuF6vbGb2JXLC/A/4NZDuppf+8DEsZ0iB26mFlNER7t2gEzh35glMs30oLe
	zjWijfv3hy5Q/Y3RvNMDelrcDiTq3dRe8bjmQ6XX2fq85Tdyk7Ku4kA8kZHPW1qmUKx0hkpO8K+
	prUABBDw59tzDw1Zp89FLYZpPmKD1IJarVn6MW9c/+xhSWCuCku/uIM2aZhjSliRD/7qBW4lF/1
	NJ55aD0RHQckmqZN/Td/7l1vWdL86+z8L6J9sevZXPwjoYAR7EQEReloLKPfAE4jDY1BCdh3mZr
	DSVYVqVfcc7afCs4PYblavCZnf2TtKSYFKHXKOdzK/S6K8qIUkFQDH1RWNqMcsJV9CSz47XHUgo
	C2k89jQcRTBKF9sK6bKQjNChH0QFC9K8+snNaFmdKkfW8Nhn2N3g9XLviNLNc0ygWSxkDXGYq//
	taNLtxBjvLdU+9fqE1lyKQ+2knGUJqSJ9mA5pp6FhdZ6r/J2zIneenlyZlUOrGYhq8mBi+
X-Received: by 2002:a05:6214:2525:b0:926:4ce0:2a27 with SMTP id 6a1803df08f44-9264ce02a89mr521172106d6.8.1798660227296;
        Wed, 30 Dec 2026 11:50:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 10/37] libsemanage: put the files of a failed commit back with any policy-version
Date: Wed, 30 Dec 2026 14:47:40 -0500
Message-ID: <20261230194807.4107545-11-stephen.smalley.work@gmail.com>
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

A commit that fails and cannot put everything back leaves a record of
the installed files that it has replaced, for the next transaction to
put them back.  The record was read with the names that the reading
process has for the installed files, and the name of the kernel policy
has the policy-version of semanage.conf in it.  After a commit with
policy-version = 34 had failed where policy.35 was installed, a
transaction with the setting removed again found

    kept /policy/policy.34
    higher /policy/policy.35

in the record, knew no file of the first name, took the second for no
higher version than its own, and did not begin: "... does not say
which installed files a commit has kept".  Only a transaction with the
policy-version of the failed commit could put the files back.

Take the version of the kernel policy that the commit installed from
the name in the record, where that is not the name of this process,
and put that file back or remove it.  The versions of the policies
that were in the way of it are compared with that version.  A record
that names policies with a higher version but not the one of the
commit is not valid.

The test for stale kernel policies now begins the transaction that
puts the files back with the default policy-version, after a commit
with a lower one has failed.

Fixes: 678eb49d7cf4 ("libsemanage: do not leave a policy of a higher version to be loaded")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 87 ++++++++++++++++---
 .../regression/test_stale_kernel_policy.c     |  6 +-
 2 files changed, 79 insertions(+), 14 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 37252ffbee0b..187c332bf2fc 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2338,6 +2338,10 @@ struct semanage_prev {
 	int old;
 	int new; /* commit number of the store that replaces it */
 	enum semanage_prev_file file[SEMANAGE_FINAL_PATH_NUM];
+	/* The version in the name of the kernel policy that the commit
+	 * installs.  The record is read by a later process as well, which
+	 * has another name for its own if policy-version was changed. */
+	unsigned long kernel;
 	/* the versions of the kernel policies with a higher version than the
 	 * one that the commit installs, which are kept as well */
 	unsigned long higher[SEMANAGE_FINAL_PREV_HIGHER];
@@ -2366,6 +2370,35 @@ static int semanage_higher_suffix(semanage_handle_t *sh, unsigned long vers,
 	return 0;
 }
 
+/* The version in the name of the kernel policy that this process installs. */
+static unsigned long semanage_kernel_suffix_version(void)
+{
+	const char *dot = strrchr(semanage_final_suffix[SEMANAGE_KERNEL], '.');
+
+	return dot ? strtoul(dot + 1, NULL, 10) : 0;
+}
+
+/* Compose in @suffix what the installed file @i of the commit that @prev
+ * is the record of has after the directory of the installed files.  Return
+ * 0 on success, -1 on error.
+ */
+static int semanage_prev_suffix(semanage_handle_t *sh,
+				const struct semanage_prev *prev, int i,
+				char *suffix, size_t size)
+{
+	int ret;
+
+	if (i == SEMANAGE_KERNEL)
+		return semanage_higher_suffix(sh, prev->kernel, suffix, size);
+	ret = snprintf(suffix, size, "%s", semanage_final_suffix[i]);
+	if (ret < 0 || (size_t)ret >= size) {
+		errno = ENAMETOOLONG;
+		ERR(sh, "Unable to compose the final paths.");
+		return -1;
+	}
+	return 0;
+}
+
 /* Compose the name of @name in the directory of the kept files.  Return 0
  * on success, -1 if it does not fit.
  */
@@ -2407,6 +2440,7 @@ static int semanage_prev_read(semanage_handle_t *sh, struct semanage_prev *prev)
 
 	memset(prev, 0, sizeof(*prev));
 	prev->old = -1;
+	prev->kernel = semanage_kernel_suffix_version();
 	if (semanage_prev_path(sh, SEMANAGE_FINAL_PREV_RECORD, path,
 			       sizeof(path)) < 0)
 		return -1;
@@ -2437,13 +2471,13 @@ static int semanage_prev_read(semanage_handle_t *sh, struct semanage_prev *prev)
 			continue;
 		}
 		if (!strncmp(line, "higher ", 7)) {
-			/* a kernel policy, with a higher version than the
-			 * installed one and named once */
+			/* a kernel policy, named once: that its version
+			 * is higher than the one of the policy that the
+			 * commit installs is looked at below */
 			name = line + 7;
 			if (!dot || strncmp(name, kernel, dot + 1 - kernel) ||
 			    !semanage_is_kernel_policy(
 				    name, kernel, dot + 1 - kernel, &vers) ||
-			    vers <= strtoul(dot + 1, NULL, 10) ||
 			    prev->num_higher == SEMANAGE_FINAL_PREV_HIGHER)
 				goto invalid;
 			for (j = 0; j < prev->num_higher; j++)
@@ -2464,6 +2498,16 @@ static int semanage_prev_read(semanage_handle_t *sh, struct semanage_prev *prev)
 		for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++)
 			if (!strcmp(name, semanage_final_suffix[i]))
 				break;
+		/* The kernel policy of a commit that was made with another
+		 * policy-version than this process has: the files to put
+		 * back are those of that commit. */
+		if (i == SEMANAGE_FINAL_PATH_NUM && dot &&
+		    semanage_is_kernel_policy(name, kernel, dot + 1 - kernel,
+					      &vers)) {
+			i = SEMANAGE_KERNEL;
+			if (prev->file[i] == PREV_UNTOUCHED)
+				prev->kernel = vers;
+		}
 		if (i == SEMANAGE_FINAL_PATH_NUM ||
 		    prev->file[i] != PREV_UNTOUCHED)
 			goto invalid;
@@ -2475,6 +2519,11 @@ static int semanage_prev_read(semanage_handle_t *sh, struct semanage_prev *prev)
 	}
 	if (!end)
 		goto invalid;
+	/* the policies that were in the way of the one of the commit */
+	for (j = 0; j < prev->num_higher; j++)
+		if (prev->file[SEMANAGE_KERNEL] == PREV_UNTOUCHED ||
+		    prev->higher[j] <= prev->kernel)
+			goto invalid;
 	status = 1;
 	goto out;
 
@@ -2811,6 +2860,7 @@ static int semanage_save_final(semanage_handle_t *sh, const bool *exists,
 	memset(prev, 0, sizeof(*prev));
 	prev->old = old;
 	prev->new = new;
+	prev->kernel = semanage_kernel_suffix_version();
 	if (semanage_find_higher_policies(sh, exists, prev) < 0)
 		return -1;
 	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
@@ -2942,15 +2992,19 @@ static int semanage_put_back_final(semanage_handle_t *sh, const char *suffix)
 static int semanage_restore_final(semanage_handle_t *sh,
 				  const struct semanage_prev *prev)
 {
-	const char *dst;
+	const char *toplevel = semanage_final_path(SEMANAGE_FINAL_SELINUX,
+						   SEMANAGE_FINAL_TOPLEVEL);
+	char dst[PATH_MAX];
 	char suffix[PATH_MAX];
 	unsigned int j;
-	int i, status = 0;
+	int i, n, status = 0;
 
 	/* every file has to be known before any of them is touched */
 	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
 		if (prev->file[i] == PREV_KEPT &&
-		    !semanage_kept_final(sh, semanage_final_suffix[i]))
+		    (semanage_prev_suffix(sh, prev, i, suffix, sizeof(suffix)) <
+			     0 ||
+		     !semanage_kept_final(sh, suffix)))
 			return -1;
 	}
 	for (j = 0; j < prev->num_higher; j++) {
@@ -2961,17 +3015,26 @@ static int semanage_restore_final(semanage_handle_t *sh,
 	}
 
 	for (i = 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
-		dst = semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
-
-		if (prev->file[i] == PREV_ABSENT) {
+		if (prev->file[i] == PREV_UNTOUCHED)
+			continue;
+		/* the name that the commit has installed the file by */
+		if (semanage_prev_suffix(sh, prev, i, suffix, sizeof(suffix)) <
+		    0) {
+			status = -1;
+			continue;
+		}
+		n = snprintf(dst, sizeof(dst), "%s%s", toplevel, suffix);
+		if (n < 0 || (size_t)n >= sizeof(dst)) {
+			errno = ENAMETOOLONG;
+			ERR(sh, "Unable to compose the final paths.");
+			status = -1;
+		} else if (prev->file[i] == PREV_ABSENT) {
 			/* dst didn't exist before the install */
 			if (unlink(dst) < 0 && errno != ENOENT) {
 				ERR(sh, "Could not remove %s.", dst);
 				status = -1;
 			}
-		} else if (prev->file[i] == PREV_KEPT &&
-			   semanage_put_back_final(
-				   sh, semanage_final_suffix[i]) < 0) {
+		} else if (semanage_put_back_final(sh, suffix) < 0) {
 			status = -1;
 		}
 	}
diff --git a/libsemanage/tests/regression/test_stale_kernel_policy.c b/libsemanage/tests/regression/test_stale_kernel_policy.c
index 3ad31c177522..48a368e0306c 100644
--- a/libsemanage/tests/regression/test_stale_kernel_policy.c
+++ b/libsemanage/tests/regression/test_stale_kernel_policy.c
@@ -654,10 +654,12 @@ int main(void)
 
 	/*
 	 * With the kept policy where it was, the next transaction puts it
-	 * back and loads the policy of before when it begins.
+	 * back and loads the policy of before when it begins.  It has the
+	 * policy-version of before the commit that failed again: the record
+	 * names the files of that commit, not those of this transaction.
 	 */
 	assert(rename("away", policy_kept(max)) == 0);
-	assert(run(root, max - 1, -1, NOTHING));
+	assert(run(root, 0, -1, NOTHING));
 	assert(runs() == before + 2);
 	assert(has_text(policy_vers(max), "current"));
 	assert(has_text(LOADED, "current"));
-- 
2.56.1

