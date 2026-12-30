Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660244;
	b=x6OzhAx/o/uTwdwN96JxqgEby/28t9STKwKddwoQasQkWvDW1m1OBzGEehCCEZAWq/N6
	 CcaK15VFE3U2bqERsk3BbvrwmcC/DngHI1MK9cmuR6Ccnp9E5djLWxyk4gYFerNwU6ges
	 1aLuDwDI56hJR+Z6tb7nrFmWIoFcPatiqu6k7V+lp7M0FzuT23oHEV7dWaN62+Vx5j9aC
	 F3kloUCSa+RYZ552+E+iR2+pWgHo6nI57fqhvL5avBQcgHBi1ehte++/wurkBQyX1E6cS
	 sFbYuSJnJuD9QQVHUOqg1t3I3kSA/MD9Gg8vAYeX/7kGVGCKR623HEk0lBUc1x6cj7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UHQgTS7tVRsdbJeIPk2B47041uFODfFG8hZjypNR8k0=;
	b=XACwH6fmUd2OsMFjG6Y/pyiO/rSuOkpFFwsot+xvsGsltpTR8rHgR3AOFMh3VgiPyZ3T
	 wcz+c9c6v4vGhaO4qGDKQmXq+4iksWkNEbcKJaSsHYata7GedMjIQUfreAttcqibaCe/b
	 QrGpx6FYjharANaNL6e6egCIlYlaFelTQCEWSC9AARhQqUk4vFwHnirkBIckYfveMPWMz
	 FNoCZIRRAiPioJxQZ1Ewnl422TNFHA83pfuipsDN89/iZ1+/KPP80p3UCD6it7YB+gp8Q
	 W+Yw9vvm3xBS3c+pMYYZZsku4f8MtJJB3WCbhcNqVRsf/BKWCiXf0DOitzDp6licARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ff/P8CFl";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0AB606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D0AB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ff/P8CFl
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9266a65edb5so47741456d6.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660243; x=1799265043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHQgTS7tVRsdbJeIPk2B47041uFODfFG8hZjypNR8k0=;
        b=ff/P8CFlYqPFzLuBvtXil/OgrxTl8coMliZI/q7WT4+bX++trw1KUPj/uPRDQO0g+K
         rKjhpkIQPojNj3e+6IeNpozo/5rY65djqaJUZjN0HCh2BWw+Bv/W5XJOhQsjaMOfaT7X
         tqiTSPPfgnbNKe2QrkhlrbUN/xSBVhdKomkhXsxXPhgBCek+YM6ZIDfo7Q+31QYOmn5Z
         m06Hfxyq+KeYD8CnJTWLiQhKgm8PggtlVrC8Zwo8R0+ThllYvDyIhpNl3eo8wOTxCVVv
         nOWbD4vHIncsFFWUKr4QQTNjkpnQ+yBns6dIQzq+Sggg5q4GYkgR/e1Z6xv6lcAiIl3h
         NZ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660243; x=1799265043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHQgTS7tVRsdbJeIPk2B47041uFODfFG8hZjypNR8k0=;
        b=BRErgVCowRquD1gS1aFuHEkPn3kDSTDDw0v7gxdEmgfznTLqnmo48zJamDpetjIvM5
         Is/Eg4RxXkGp2sJB0tgyqtYLeae5W5hA0UJFzoVVEw84UJvQhDtBHLsUlKSDa/SfS9/t
         8A3sSpfTv2WtKCFzdh9hb32IuyXQYTovJtWqW+I8CAfFBP/QsOJS44LyIYo/ViI6Uihk
         O0iP8PWPCTDHx1XPYkdF3SS9jXU0yOjsTyuKtlpcO4jZ57iIyTtj6JeDI9n3Rw8GbeOC
         v/7PAiNn27jLclimjok4v4/wbVkNhMnon1x6Snuzcf387H9uEDsAsUi30rNb1W0JTZXQ
         6nOQ==
X-Gm-Message-State: AB4q+uHFmz6GdeggyTYWbmAfxtEYNliPDmYUPhOSAeLzT3eo7PU+pHNR
	hKZ8jDo69UDzoQOv4SPMQLcaQAQwqs8SrQFTS/fWrflD2LP8ZZwHPL0xH4HN4Glb
X-Gm-Gg: AZFdTZcblkVoo0utF5M8QZzHisss74V0ev9NqGjnUztJgafO1q1gTmC2u8xeD/5zy4C
	Gqwv65Mv5jRc/uV7ikNWmyyUVL6gRsA0QqZbCibSsbRJWPA8fZenY9o2p8/jvEYyMzdK/+FnriE
	AU/qMwQETxMzEeiLWIznAhIcuA5RGtq5odDp6umbWk62LUWdwq2Xryam2Ao9RBjJgmy5C0r0M7M
	/5IX9+xMPKj9A8+7nIC6k/iLcnfqD2jDkP6sxf3zONRCVoBD0Bk5UYRd/tN5sPxx6Lp5UWVtTtN
	pYCTt0+VhQ445Umwc0iFAFkRw6uM1augJ6tmWbnxN7Q/By0M18wV23XBAy07b/ZXrMGc4++NRH8
	x5io7Y8eyG53KmBSvnDXVI/zN4dM1VIidBo7NbK9hrZsFGwlC761hj3WRRYNJ9E6oOMiUs8y5Bl
	5QQf0Zl7lo1N4j3zhUQCYS4rBSYYTJgR9TTx8ggfXXd+fXhzs5T3ExFeY0F48su5wkYWmLGQ134
	3myT1E+gktrJdA4bla8ORLAQD/0vMoj5z0mG/VPQA5LOZpblEZeV6dFDHBtYaEtwBuJFaLFRC30
	/e0br/JgxyxKEpaAof4jBii18cxJIHtZsgobW87OcT4d/7pmOsAVdt9LkpfVZMxnHA2Fc3hrn/G
	GMFaL/jTh2opMlmA0IBFT9fCV0gPfqztHtLGmUdRBja4heMYbUBeiFNP2xgqns+rDAN28ZPX5rA
	8iJdTyx6SnQ/RcVg+teJlaG6k5sfAWiaUnFyzTlQ0QKGs6aKwnCO5tFlXqPyQdYQLR63Wv
X-Received: by 2002:a05:6214:ccd:b0:924:9647:4894 with SMTP id 6a1803df08f44-9249fba1b77mr519819206d6.2.1798660242437;
        Wed, 30 Dec 2026 11:50:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 35/37] libsemanage: load a policy that was not in the way of a failed commit
Date: Wed, 30 Dec 2026 14:48:05 -0500
Message-ID: <20261230194807.4107545-36-stephen.smalley.work@gmail.com>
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

When a commit fails after it has loaded its policy, the previous
policy is loaded again once the installed files are back.  That is
left out when the commit has neither replaced a kernel policy nor
removed one with a higher version: there was no policy before it
then, and the commit says that its own may still be loaded.

No file of before under the name of the new policy does not mean that
there was no policy, though.  The policy loader goes down from the
highest version that it can load and looks in the directory of the
vendor as well, so the policy of before may be

  - one with a lower version in the policy directory, as for the
    first commit after policy-version was raised: policy.32 is
    installed and the commit installs policy.33, or

  - one in /usr/lib/selinux/<store>/policy, with no policy in
    /etc/selinux/<store>/policy at all.

Neither is in the way of the commit, and both are left where they
are.  When the commit fails, its policy is removed and the record is
dropped, and the policy of the commit stays loaded although the
installed one is another, with no message.

Look for a policy that the loader would take without the one of the
commit, and have it loaded in that case as well.  That it is there is
found out when it is needed and not noted in the record, so records
that are left by the releases so far are treated alike.  If it cannot
be found out, a policy is taken to be there: running the loader then
does no harm.  That is so when a directory cannot be read and when a
file with the name of a policy cannot be looked at; only one that is
gone since the directory was read is not there.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 183 +++++++++++++++---
 .../regression/test_stale_kernel_policy.c     | 135 +++++++++++++
 2 files changed, 287 insertions(+), 31 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 35bfa9afb177..ea5fa9185229 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2070,49 +2070,76 @@ static bool semanage_is_kernel_policy(const char *entry, const char *name,
  * the way like one of ours.  Returns 0 if there is none, -1 if there is
  * one or if that could not be found out.
  */
-static int semanage_check_vendor_policies(semanage_handle_t *sh)
+/* The installed kernel policy is <policy directory>/<name>.<version>.  Set
+ * @name to the name, @prefix_len to its length up to the version and
+ * @installed to the version, and compose in @fn the directory of the vendor
+ * that the policy loader looks for such a file in as well.  Returns 0 on
+ * success, -1 on error.
+ */
+static int semanage_vendor_policy_dir(semanage_handle_t *sh, char *fn,
+				      size_t size, const char **name,
+				      size_t *prefix_len,
+				      unsigned long *installed)
 {
 	const char *dst =
 		semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_KERNEL);
 	const char *toplevel = semanage_final_path(SEMANAGE_FINAL_SELINUX,
 						   SEMANAGE_FINAL_TOPLEVEL);
 	const char *root = semanage_root();
-	const char *name, *vers, *store;
-	size_t prefix_len;
-	unsigned long installed, value;
-	long loadable;
-	char fn[PATH_MAX];
-	struct dirent *entry;
-	DIR *dir;
-	int ret, status = 0;
+	const char *vers, *store;
+	int ret;
 
-	name = strrchr(dst, '/');
-	vers = name ? strrchr(name, '.') : NULL;
+	*name = strrchr(dst, '/');
+	vers = *name ? strrchr(*name, '.') : NULL;
 	if (!vers || !isdigit((unsigned char)vers[1]) ||
 	    strlen(toplevel) < strlen(root) + strlen(selinux_path()) ||
 	    strncmp(dst, toplevel, strlen(toplevel)) != 0) {
 		ERR(sh, "Unable to compose the final paths.");
 		return -1;
 	}
-	name++;
+	(*name)++;
 	vers++;
-	prefix_len = vers - name;
-	installed = strtoul(vers, NULL, 10);
+	*prefix_len = vers - *name;
+	*installed = strtoul(vers, NULL, 10);
 	store = toplevel + strlen(root) + strlen(selinux_path());
 
 	/* the directory of dst, below the directory of the vendor */
-	ret = snprintf(fn, sizeof(fn), "%s" SEMANAGE_VENDOR_SELINUX "%s%.*s",
-		       root, store, (int)(name - 1 - dst - strlen(toplevel)),
+	ret = snprintf(fn, size, "%s" SEMANAGE_VENDOR_SELINUX "%s%.*s", root,
+		       store, (int)(*name - 1 - dst - strlen(toplevel)),
 		       dst + strlen(toplevel));
-	if (ret < 0 || (size_t)ret >= sizeof(fn)) {
+	if (ret < 0 || (size_t)ret >= size) {
 		ERR(sh, "Unable to compose the final paths.");
 		return -1;
 	}
+	return 0;
+}
+
+/* The highest version of a policy that the policy loader takes, as
+ * selinux_mkload_policy() has it.
+ */
+static unsigned long semanage_loadable_version(void)
+{
+	long loadable = sepol_policy_kern_vers_max();
 
-	/* as selinux_mkload_policy() has it */
-	loadable = sepol_policy_kern_vers_max();
 	if (security_policyvers() > loadable)
 		loadable = security_policyvers();
+	return loadable;
+}
+
+static int semanage_check_vendor_policies(semanage_handle_t *sh)
+{
+	const char *name;
+	size_t prefix_len;
+	unsigned long installed, value;
+	unsigned long loadable = semanage_loadable_version();
+	char fn[PATH_MAX];
+	struct dirent *entry;
+	DIR *dir;
+	int status = 0;
+
+	if (semanage_vendor_policy_dir(sh, fn, sizeof(fn), &name, &prefix_len,
+				       &installed) < 0)
+		return -1;
 
 	dir = opendir(fn);
 	if (dir == NULL) {
@@ -2135,7 +2162,7 @@ static int semanage_check_vendor_policies(semanage_handle_t *sh)
 		if (!semanage_is_kernel_policy(entry->d_name, name, prefix_len,
 					       &value))
 			continue;
-		if (value > installed && value <= (unsigned long)loadable) {
+		if (value > installed && value <= loadable) {
 			ERR(sh,
 			    "%s/%s would be loaded in place of the policy of version %lu that is to be installed. Set policy-version to %lu or higher in semanage.conf.",
 			    fn, entry->d_name, installed, value);
@@ -2176,6 +2203,84 @@ static int semanage_kernel_policy_name(semanage_handle_t *sh, char *dir,
 	return 0;
 }
 
+/* Tell whether @dir has a kernel policy that the policy loader takes, other
+ * than the one of the version @skip if that is not 0.  Returns 1 if it has
+ * one, 0 if not, and -1 if that could not be found out: the directory
+ * cannot be read, or an entry with the name of a policy cannot be looked
+ * at.
+ */
+static int semanage_dir_has_policy(semanage_handle_t *sh, const char *path,
+				   const char *name, size_t prefix_len,
+				   unsigned long skip)
+{
+	unsigned long loadable = semanage_loadable_version();
+	unsigned long value;
+	struct dirent *entry;
+	struct stat sb;
+	DIR *dir = opendir(path);
+	int status = 0;
+
+	if (dir == NULL) {
+		if (errno == ENOENT || errno == ENOTDIR)
+			return 0;
+		ERR(sh, "Could not open directory %s.", path);
+		return -1;
+	}
+	while (status == 0) {
+		errno = 0;
+		entry = readdir(dir);
+		if (entry == NULL) {
+			if (errno != 0) {
+				ERR(sh, "Could not read directory %s.", path);
+				status = -1;
+			}
+			break;
+		}
+		if (!semanage_is_kernel_policy(entry->d_name, name, prefix_len,
+					       &value) ||
+		    value > loadable || (skip && value == skip))
+			continue;
+		if (fstatat(dirfd(dir), entry->d_name, &sb,
+			    AT_SYMLINK_NOFOLLOW) < 0) {
+			/* removed since it was read: not there.  With any
+			 * other error it may be a policy. */
+			if (errno == ENOENT)
+				continue;
+			ERR(sh, "Could not stat %s/%s.", path, entry->d_name);
+			status = -1;
+		} else if (S_ISREG(sb.st_mode) || S_ISLNK(sb.st_mode)) {
+			status = 1;
+		}
+	}
+	closedir(dir);
+	return status;
+}
+
+/* Tell whether the policy loader finds a kernel policy without the one that
+ * the commit installs: in the policy directory under another version, or in
+ * the directory of the vendor.  @skip is the version of that policy.
+ * Returns 1 if it does, 0 if not, and -1 if that could not be found out.
+ */
+static int semanage_other_policy(semanage_handle_t *sh, unsigned long skip)
+{
+	char path[PATH_MAX];
+	const char *name;
+	size_t prefix_len;
+	unsigned long installed;
+	int status;
+
+	if (semanage_kernel_policy_name(sh, path, sizeof(path), &name,
+					&prefix_len, &installed) < 0)
+		return -1;
+	status = semanage_dir_has_policy(sh, path, name, prefix_len, skip);
+	if (status != 0)
+		return status;
+	if (semanage_vendor_policy_dir(sh, path, sizeof(path), &name,
+				       &prefix_len, &installed) < 0)
+		return -1;
+	return semanage_dir_has_policy(sh, path, name, prefix_len, 0);
+}
+
 struct semanage_prev;
 static int semanage_remove_higher_policies(semanage_handle_t *sh,
 					   const struct semanage_prev *prev);
@@ -2452,6 +2557,24 @@ struct semanage_prev {
 	unsigned int num_higher;
 };
 
+/* Tell whether there is a policy to load again when the files that @prev
+ * names are the installed ones: the commit has installed a policy, which it
+ * may have loaded, and the policy loader finds one without it.  That is the
+ * policy that the commit has replaced or one with a higher version that it
+ * has removed.  If the commit has installed its policy under a name that
+ * was free, it is a policy with a lower version or one of the vendor, which
+ * were not in its way and are where they were.  A policy is taken to be
+ * there if that cannot be found out.
+ */
+static bool semanage_prev_loads(semanage_handle_t *sh,
+				const struct semanage_prev *prev)
+{
+	if (prev->file[SEMANAGE_KERNEL] == PREV_KEPT || prev->num_higher)
+		return true;
+	return prev->file[SEMANAGE_KERNEL] == PREV_ABSENT &&
+	       semanage_other_policy(sh, prev->kernel) != 0;
+}
+
 /* Compose in @suffix what the installed kernel policy of version @vers has
  * after the directory of the installed files.  Return 0 on success, -1 on
  * error.
@@ -2966,9 +3089,7 @@ static int semanage_save_final(semanage_handle_t *sh, const bool *exists,
 	case 0:
 		break;
 	case 1:
-		if (loads &&
-		    (prev->file[SEMANAGE_KERNEL] == PREV_KEPT ||
-		     prev->num_higher) &&
+		if (loads && semanage_prev_loads(sh, prev) &&
 		    semanage_reload_note(sh) < 0)
 			return -1;
 		if (semanage_restore_final(sh, prev, false) == 0)
@@ -3176,12 +3297,13 @@ static int semanage_restore_final(semanage_handle_t *sh,
 			status = -1;
 	}
 
-	/* One of the policies with a higher version is the one to load.
-	 * Every file is back when it is loaded: that it cannot be loaded is
-	 * then all that is left, and the caller says so. */
+	/* One of the policies with a higher version is the one to load, or
+	 * one that was not in the way of the commit, if its own policy has
+	 * no file of before.  Every file is back when it is loaded: that it
+	 * cannot be loaded is then all that is left, and the caller says
+	 * so. */
 	if (status == 0 && load && sh->do_reload &&
-	    (prev->file[SEMANAGE_KERNEL] == PREV_KEPT || prev->num_higher) &&
-	    semanage_load_final(sh) != 0)
+	    semanage_prev_loads(sh, prev) && semanage_load_final(sh) != 0)
 		return 1;
 
 	if (status == 0 && semanage_forget_final(sh) < 0)
@@ -3496,8 +3618,7 @@ int semanage_recover_final(semanage_handle_t *sh)
 		 * policy by default where SELinux is disabled, and never the
 		 * one of another store. */
 		if (status == 0 && !sh->do_reload &&
-		    (prev.file[SEMANAGE_KERNEL] == PREV_KEPT ||
-		     prev.num_higher)) {
+		    semanage_prev_loads(sh, &prev)) {
 			errsv = errno;
 			skipped = is_selinux_enabled() > 0 &&
 				  semanage_final_is_loaded(sh) > 0;
@@ -3665,7 +3786,7 @@ static int semanage_commit_sandbox(semanage_handle_t *sh, bool loads)
 	/* Whether there is no policy to load again once the one of this
 	 * commit is loaded.  It is noted here: the record is read again
 	 * when the commit fails, and that need not work. */
-	no_policy = prev.file[SEMANAGE_KERNEL] != PREV_KEPT && !prev.num_higher;
+	no_policy = !semanage_prev_loads(sh, &prev);
 	if (semanage_get_active_lock(sh) < 0) {
 		(void)semanage_forget_final(sh);
 		return -1;
diff --git a/libsemanage/tests/regression/test_stale_kernel_policy.c b/libsemanage/tests/regression/test_stale_kernel_policy.c
index 8f00b5da1a7b..c2fbf1c2fdf5 100644
--- a/libsemanage/tests/regression/test_stale_kernel_policy.c
+++ b/libsemanage/tests/regression/test_stale_kernel_policy.c
@@ -44,12 +44,16 @@ static int test_linkat(int olddirfd, const char *oldpath, int newdirfd,
 		       const char *newpath, int flags);
 static int test_unlink(const char *path);
 static int test_rmdir(const char *path);
+static int test_fstatat(int dirfd, const char *path, struct stat *sb,
+			int flags);
+#define fstatat test_fstatat
 #define rmdir test_rmdir
 #define readdir test_readdir
 #define fopen test_fopen
 #define linkat test_linkat
 #define unlink test_unlink
 #include "../../src/semanage_store.c"
+#undef fstatat
 #undef readdir
 #undef fopen
 #undef linkat
@@ -251,6 +255,9 @@ static bool fail_record_on; /* and at each one after it */
 static int fail_link; /* nor can this one be put back */
 static const char *fail_rmdir; /* this directory cannot be removed */
 
+static int fail_stat; /* no policy up to this version can be looked at */
+static int fail_stat_errno; /* with this error */
+
 static bool is_policy_dir(int fd)
 {
 	struct stat policy_dir, sb;
@@ -259,6 +266,17 @@ static bool is_policy_dir(int fd)
 	       sb.st_dev == policy_dir.st_dev && sb.st_ino == policy_dir.st_ino;
 }
 
+static int test_fstatat(int dirfd, const char *path, struct stat *sb, int flags)
+{
+	if (fail_stat && !strncmp(path, "policy.", 7) &&
+	    path[7 + strspn(path + 7, "0123456789")] == '\0' &&
+	    atoi(path + 7) <= fail_stat && is_policy_dir(dirfd)) {
+		errno = fail_stat_errno;
+		return -1;
+	}
+	return fstatat(dirfd, path, sb, flags);
+}
+
 static struct dirent *test_readdir(DIR *dir)
 {
 	if (fail_scan && is_policy_dir(dirfd(dir)) && --fail_scan == 0) {
@@ -399,6 +417,18 @@ static unsigned int image_vers(const char *path)
 	return vers;
 }
 
+/* Whether the policy directory has a policy that the loader looks for. */
+static bool has_policy(void)
+{
+	int vers;
+
+	for (vers = sepol_policy_kern_vers_min();
+	     vers <= sepol_policy_kern_vers_max() + 1; vers++)
+		if (exists(policy_vers(vers)))
+			return true;
+	return false;
+}
+
 /* What a commit changes */
 enum change {
 	BASE, /* install the base module */
@@ -779,6 +809,79 @@ int main(void)
 	assert(run(root, 0, -1, BOOLEAN_OFF));
 	assert(run(root, 0, -1, BOOLEAN_ON));
 
+	/*
+	 * A commit installs its policy under a name that was free, as the
+	 * first one does after policy-version is raised: the policy of
+	 * before has a lower version, was not in its way and stays where it
+	 * is.  It is the one to load again when the commit fails, although
+	 * nothing was kept under the name of the policy of the commit.  The
+	 * commit has loaded its policy and cannot be completed: its policy
+	 * is removed, and the one of before is loaded.  The policies of the
+	 * vendor are out of the way for this: they are looked at below.
+	 */
+	assert(rename(VENDOR_DIR, "vendor.away") == 0);
+	assert(run(root, max - 1, -1, BOOLEAN_OFF));
+	assert(!exists(policy_vers(max)));
+	assert(same_file(LOADED, policy_vers(max - 1)));
+	(void)unlink(MESSAGES);
+	fail_record = 2;
+	before = runs();
+	assert(!run(root, 0, -1, BOOLEAN_ON));
+	fail_record = 0;
+	assert(runs() == before + 2);
+	assert(!exists(policy_vers(max)));
+	assert(same_file(LOADED, policy_vers(max - 1)));
+	assert(!exists(SAVED));
+	assert(!has_message("may still be loaded"));
+
+	/*
+	 * The policies of before cannot be looked at when the commit fails.
+	 * One may be a policy all the same, so the loader is run for it.
+	 * Only when they are no longer there is there no policy of before.
+	 */
+	(void)unlink(MESSAGES);
+	fail_record = 2;
+	fail_stat = max - 1;
+	fail_stat_errno = EACCES;
+	before = runs();
+	assert(!run(root, 0, -1, BOOLEAN_ON));
+	assert(runs() == before + 2);
+	assert(!exists(policy_vers(max)));
+	assert(same_file(LOADED, policy_vers(max - 1)));
+	assert(!exists(SAVED));
+	assert(!has_message("may still be loaded"));
+	assert(has_message("Could not stat"));
+	(void)unlink(MESSAGES);
+	fail_record = 2;
+	fail_stat_errno = ENOENT;
+	before = runs();
+	assert(!run(root, 0, -1, BOOLEAN_ON));
+	fail_record = 0;
+	fail_stat = 0;
+	assert(runs() == before + 1);
+	assert(!exists(policy_vers(max)));
+	assert(!exists(SAVED));
+	assert(has_message("may still be loaded"));
+	assert(!has_message("Could not stat"));
+
+	/*
+	 * Its policy is refused, and so is the one of before then: that is
+	 * all that is left, and the next transaction loads it.
+	 */
+	write_file(REFUSE, "");
+	before = runs();
+	assert(!run(root, 0, -1, BOOLEAN_ON));
+	assert(runs() == before + 2);
+	assert(!exists(policy_vers(max)));
+	assert(exists(RECORD));
+	assert(has_message("but the previous policy could not be reloaded"));
+	assert(unlink(REFUSE) == 0);
+	assert(run(root, max - 1, -1, NOTHING));
+	assert(runs() == before + 3);
+	assert(same_file(LOADED, policy_vers(max - 1)));
+	assert(!exists(SAVED));
+	assert(rename("vendor.away", VENDOR_DIR) == 0);
+
 	/*
 	 * A process keeps the paths of its first handle, so a second handle
 	 * with a lower policy-version installs a policy of that version
@@ -790,6 +893,38 @@ int main(void)
 	assert(exists(policy_vers(max + 1)));
 	assert(!exists(SAVED));
 
+	/*
+	 * The same with a policy of the vendor and none of ours: the policy
+	 * loader takes that one when the policy of the commit is removed.
+	 * The loader of the test does not look there, so only its runs are
+	 * counted.  Without the policy of the vendor there is none to load
+	 * again, and the commit says so.
+	 */
+	(void)unlink(policy_vers(max - 2));
+	(void)unlink(policy_vers(max - 1));
+	assert(unlink(policy_vers(max)) == 0);
+	assert(unlink(policy_vers(max + 1)) == 0);
+	assert(!has_policy());
+	assert(exists(vendor_vers(max - 1)));
+	(void)unlink(MESSAGES);
+	fail_record = 2;
+	before = runs();
+	assert(!run(root, 0, -1, BOOLEAN_OFF));
+	fail_record = 0;
+	assert(runs() == before + 2);
+	assert(!has_policy());
+	assert(!exists(SAVED));
+	assert(!has_message("may still be loaded"));
+	assert(unlink(vendor_vers(max - 1)) == 0);
+	assert(unlink(vendor_vers(max - 2)) == 0);
+	fail_record = 2;
+	before = runs();
+	assert(!run(root, 0, -1, BOOLEAN_OFF));
+	fail_record = 0;
+	assert(runs() == before + 1);
+	assert(!exists(SAVED));
+	assert(has_message("may still be loaded"));
+
 	assert(chdir("/") == 0);
 	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
 	printf("Stale kernel policies: passed.\n");
-- 
2.56.1

