Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492103;
	b=1N77amb7aXyG0n+os38TeY7MeDl2D1Z3phCWp8a8wEA60H4NMJlVL0Hjxxl9cR1ZqSrj
	 rmxhtgt1SlWCtPNkWl+nLLIKRZTtVZAQc2zpGrz4+eKxCaK/7LJChy0/iOE8dDKOkH5vS
	 tyB4U6DlLvBr404rTiFVQSDUrVcCwviaqBCj/W2ufsupRqBuyZjHV3WybH5L7GC2v2M8p
	 TPhZCTs/voi4KR7BOZDWlDMjE9uuCdh85epYR0gWirszY4dwCvTXKSQCjnESHO+C//vVb
	 zS3QHaiCecTc63zG5BJkVjBRrhMVCH2HxASjBW8IQV+8q7PYYtHGWJblxtPm3ressqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=goR64Q+mazLc0xnXhThdCuCT5M8OMjvO15qdtz3n1y0=;
	b=2iaKL1bRsSKvFsQCLIXFWaVDCV/vWCWYhYBdWnXtBJklUsTF7EQ9atu8ZEFmTIpq/kx/
	 Ox5bgEm/rEcATqLb8U/1ewx1mForyyvmHQnShOS1LuYlpT4zJr6b0LeL0/v3AExZDAvJI
	 9X4kuf8c5HAoOiNBJLIg/Ql6jmbe6pisY/bxzaAk3qhIpxKQZDG9Rz0fUE63kuMSJhoqE
	 fkE/OgbJ8AUgmGhsL67b1MZP3Vswr1cMl7LFOqPqiBieI7D39J2ai8dX468mTu176hfz/
	 YpLLRNgavmuUIam8S1s/ja0qR/R/D0qI92zI0mmkMaFFYiXid3Rzl1Jyrwkvx6TzyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCYU15wl;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9EA606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9EA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCYU15wl
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93a40a9a01aso761987785a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492102; x=1799096902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goR64Q+mazLc0xnXhThdCuCT5M8OMjvO15qdtz3n1y0=;
        b=VCYU15wl4Cy+KpmP3pKLDnlvNuEHKq/GopWSUoSEDj0OJRk72tKJuv8ICWumtThpH8
         7kYYkURxAntMEAiU9ZQ/aqAxZDmU5l8s5rpDue6Y4vFrIL9GySE8LEH3GHdqG4zBvrjf
         CvAMtTc1r0vxf83VqQ7LVab3fOgMUNaqUOd93ij/IRY0fOjVuXfNkl3oyoTAcgobKMUt
         EpgXRm1Gh1lMbCLPs9EJmv3cBQJ+ViqgAk/QT3xjci2OP9kIb2UNqjzFjKJe6T1C2xpp
         JVKJPI1CqySxwGFVk8kDN/EFTj7s47+Jf26qCXCZTM7ugL5XE4wy+UhEmdBpiWdw3bA0
         8T4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492102; x=1799096902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=goR64Q+mazLc0xnXhThdCuCT5M8OMjvO15qdtz3n1y0=;
        b=ZTa+IHGio5p7s0X5awLsL1tZa3Grly76rMxNpCQmNgarDlzDl1NOtQ6BZhKtP092iq
         wT3Y3EciUTC9aXWuQjHYkxcGZKObRvSUYIEsn/159hVPcZ48I4hsdmtttXkE7q7ckM0Q
         QXnxdQHA6ycbRbTqfv94Xo7vP1oB2TNl3CUntObXki+vP/8KI5T4eFwBiuDQH4O5tAaO
         w5Y6SmDExMAWJAex/csVuYYoIsiaPv8zoNGbHFZj+kSfsHA4u+XGRMMVwQr8+DpcdDWc
         logIRu076z2E9Uu82nNIjnrd2/9uAEiEWkdopdPWAyiczFAEDCvGQ9fnViKuOEShwmZP
         v8ow==
X-Gm-Message-State: AB4q+uEfZIIbkWQNKEytD0OsL7ASVE/B6QD3pru5Oc44vmU1qOW8qbYw
	mclUusymLr9RrrG/9T6g71brF0/+vzq3gvAuyC6riopz1QaDJoOUBIibnpmL2W2H
X-Gm-Gg: AZFdTZeVD/BfYRq8rRhpXvJKJmL5xdil3NzW7s9RW7gBn7ZKEFsAuZUu2YsbnMlv6mT
	UvXiGAknRm/c83pCHEIGm4DrRGH2HwcfSS7qyLCbtRFPi6X6GkRAnUxoHs78EKnNt4bvfEfulw4
	l7TIFd2ch2jIK8azKbnjX+Caxv0p4LvmL5Ds8iRWKXnmafetmBrwKqGpbBU7SiHHJfLP5N0rGJz
	4hEtOEHJDr0OhcQkn3Weyzr0M8He8r+mjjjmA8xt3m/zECxbBvvDZjGgiw/UMTD0Tc5D4Tk2Bwi
	z9mPXit+oPSLzsPliptpj4OvFTXd4ptyuvUpgLMW6fsXnpjUD1W7C6Csq1DI3WRR7+DG6/AoRF2
	97+aI9dcBrEmKeDKDJRkySye/kt159YRLOGFjAtckQAqW2MhB8507HzE4DuTA6kQ2iWOMzYD71J
	Li3lQQ9imtw1kVH8f5vb3rY3w9y3CyFAhEke/7JBMYE5q7QRQGdkEc5qEXiu6a6I4dhfAoiB97E
	RUy76IPF8uKevb2ea8Ye+lDyrwCD2LBq46yZsHH7aspgz0aedz33VpxLqowlcYWoJO9H5/AUttj
	Z12KNZCGkit7eHOBzNmBATegmeKrgKi/xQN51P/XN8sPhoOYGw43ljf0qWPOsBpy/CouxkWZAAo
	vNEuu5S3sPyPgaaA6ZFSQU1fSstKsZCXl0jruuMd5XyBwcqZNiiMF0oVE9K6OJZ5PBj5A6yJWRj
	H4IyvU2/AsvLTAlII5K6ObdOOtU9k+FH24uOJ4W34Cth8mf5dtlWi4T5y3HOm+8QF9O58Y
X-Received: by 2002:a05:620a:29c5:b0:954:5bb5:8b4d with SMTP id af79cd13be357-95625e134f2mr3392729185a.0.1798492101914;
        Mon, 28 Dec 2026 13:08:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:21 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 120/423] libselinux: keep a context readable while validation replaces it
Date: Mon, 28 Dec 2026 16:01:11 -0500
Message-ID: <20261228210648.3758819-120-stephen.smalley.work@gmail.com>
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

A program that uses a label handle from several threads can read a
context string that another thread has freed.  This happens with

    selinux_file_context_verify(dir, 0);
    selinux_restorecon_parallel(dir, SELINUX_RESTORECON_RECURSE, 0);

where the first call installs the canonicalization callback of the
matchpathcon interface, and the threads of the second look up paths
in one handle.

The first lookup of an entry validates its context.  The callback is
given the address of the context of the entry and may free the
string and put another in its place, under the lock of the entry.
The comparison with "<<none>>", the digest of the partial matches,
the log messages and the copy of the result of a lookup read the
string without that lock.

Give the callback a copy.  A copy that it accepted and changed
becomes the context of the entry with an atomic store, and the string
that it replaces stays allocated until the handle is closed.  The
readers load the pointer atomically and get one of the two strings,
both valid.  This holds for the SELINUX_CB_VALIDATE callback and for
the callbacks of set_matchpathcon_canoncon() and
set_matchpathcon_invalidcon(), in all backends.

Fixes: 02f302fc5ba3 ("selinux_restorecon: introduce selinux_restorecon_parallel(3)")
Reference: ANT-2026-8H3CH1VE
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label.c                    |  33 +++-
 libselinux/src/label_backends_android.c   |   1 +
 libselinux/src/label_db.c                 |   2 +
 libselinux/src/label_file.c               |  47 +++--
 libselinux/src/label_file.h               |   2 +
 libselinux/src/label_internal.h           |  11 +-
 libselinux/src/label_media.c              |   1 +
 libselinux/src/label_x.c                  |   1 +
 libselinux/src/matchpathcon.c             |  22 ++-
 libselinux/tests/.gitignore               |   1 +
 libselinux/tests/Makefile                 |   6 +
 libselinux/tests/test_validate_lifetime.c | 207 ++++++++++++++++++++++
 12 files changed, 301 insertions(+), 33 deletions(-)
 create mode 100644 libselinux/tests/test_validate_lifetime.c

diff --git a/libselinux/src/label.c b/libselinux/src/label.c
index 89ba00be2cf8..3861c5bb3464 100644
--- a/libselinux/src/label.c
+++ b/libselinux/src/label.c
@@ -126,9 +126,29 @@ static inline int selabel_is_validate_set(const struct selinux_opt *opts,
 	return 0;
 }
 
+/*
+ * A validation callback is free to release the context it is handed and to
+ * put another in its place, yet other threads read ctx_raw without taking the
+ * lock.  The callback therefore works on a copy.  This function takes over
+ * that copy once it was accepted, and the string it supersedes stays allocated
+ * until the handle is closed.  The caller must hold the lock, and must not
+ * call this more than once for a record.
+ */
+void selabel_set_validated(struct selabel_lookup_rec *contexts, char *ctx)
+{
+	if (strcmp(ctx, contexts->ctx_raw) != 0) {
+		contexts->ctx_orig = contexts->ctx_raw;
+		__atomic_store_n(&contexts->ctx_raw, ctx, __ATOMIC_RELEASE);
+	} else
+		free(ctx);
+
+	__atomic_store_n(&contexts->validated, true, __ATOMIC_RELEASE);
+}
+
 int selabel_validate(struct selabel_lookup_rec *contexts)
 {
 	bool validated;
+	char *ctx;
 	int rc;
 
 	validated = __atomic_load_n(&contexts->validated, __ATOMIC_ACQUIRE);
@@ -144,9 +164,12 @@ int selabel_validate(struct selabel_lookup_rec *contexts)
 		return 0;
 	}
 
-	rc = selinux_validate(&contexts->ctx_raw);
-	if (rc == 0)
-		__atomic_store_n(&contexts->validated, true, __ATOMIC_RELEASE);
+	ctx = strdup(contexts->ctx_raw);
+	rc = ctx ? selinux_validate(&ctx) : -1;
+	if (rc >= 0)
+		selabel_set_validated(contexts, ctx);
+	else
+		free(ctx);
 
 	__pthread_mutex_unlock(&contexts->lock);
 
@@ -309,7 +332,7 @@ int selabel_lookup_raw(struct selabel_handle *rec, char **con, const char *key,
 	if (!lr)
 		return -1;
 
-	*con = strdup(lr->ctx_raw);
+	*con = strdup(selabel_ctx_raw(lr));
 	return *con ? 0 : -1;
 }
 
@@ -382,7 +405,7 @@ int selabel_lookup_best_match_raw(struct selabel_handle *rec, char **con,
 	if (!lr)
 		return -1;
 
-	*con = strdup(lr->ctx_raw);
+	*con = strdup(selabel_ctx_raw(lr));
 	return *con ? 0 : -1;
 }
 
diff --git a/libselinux/src/label_backends_android.c b/libselinux/src/label_backends_android.c
index 9e4b01b1c584..7cea4882b04f 100644
--- a/libselinux/src/label_backends_android.c
+++ b/libselinux/src/label_backends_android.c
@@ -268,6 +268,7 @@ static void closef(struct selabel_handle *rec)
 		spec = &data->spec_arr[i];
 		free(spec->property_key);
 		free(spec->lr.ctx_raw);
+		free(spec->lr.ctx_orig);
 		free(spec->lr.ctx_trans);
 	}
 
diff --git a/libselinux/src/label_db.c b/libselinux/src/label_db.c
index 8b339296094c..7ca18be7ffb7 100644
--- a/libselinux/src/label_db.c
+++ b/libselinux/src/label_db.c
@@ -184,6 +184,7 @@ static void db_close(struct selabel_handle *rec)
 		spec = &catalog->specs[i];
 		free(spec->key);
 		free(spec->lr.ctx_raw);
+		free(spec->lr.ctx_orig);
 		free(spec->lr.ctx_trans);
 		__pthread_mutex_destroy(&spec->lr.lock);
 	}
@@ -368,6 +369,7 @@ out_error:
 
 		free(spec->key);
 		free(spec->lr.ctx_raw);
+		free(spec->lr.ctx_orig);
 		free(spec->lr.ctx_trans);
 		__pthread_mutex_destroy(&spec->lr.lock);
 	}
diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index e6ad25523356..7902216d60e7 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -38,6 +38,7 @@ void free_spec_node(struct spec_node *node)
 		struct literal_spec *lspec = &node->literal_specs[i];
 
 		free(lspec->lr.ctx_raw);
+		free(lspec->lr.ctx_orig);
 		free(lspec->lr.ctx_trans);
 		__pthread_mutex_destroy(&lspec->lr.lock);
 
@@ -53,6 +54,7 @@ void free_spec_node(struct spec_node *node)
 		struct regex_spec *rspec = &node->regex_specs[i];
 
 		free(rspec->lr.ctx_raw);
+		free(rspec->lr.ctx_orig);
 		free(rspec->lr.ctx_trans);
 		__pthread_mutex_destroy(&rspec->lr.lock);
 		regex_data_free(rspec->regex);
@@ -321,6 +323,7 @@ static int merge_spec_nodes(struct spec_node *restrict dest,
 				source->literal_specs[i].regex_str = NULL;
 				source->literal_specs[i].literal_match = NULL;
 				source->literal_specs[i].lr.ctx_raw = NULL;
+				source->literal_specs[i].lr.ctx_orig = NULL;
 				source->literal_specs[i].lr.ctx_trans = NULL;
 			}
 
@@ -366,6 +369,7 @@ static int merge_spec_nodes(struct spec_node *restrict dest,
 			for (uint32_t i = 0; i < source->regex_specs_num; i++) {
 				source->regex_specs[i].regex_str = NULL;
 				source->regex_specs[i].lr.ctx_raw = NULL;
+				source->regex_specs[i].lr.ctx_orig = NULL;
 				source->regex_specs[i].lr.ctx_trans = NULL;
 				source->regex_specs[i].regex = NULL;
 				source->regex_specs[i].regex_compiled = false;
@@ -2196,6 +2200,11 @@ FUZZ_EXTERN void free_lookup_result(struct lookup_result *result)
 	}
 }
 
+static inline bool lr_is_none(const struct selabel_lookup_rec *lr)
+{
+	return strcmp(selabel_ctx_raw(lr), "<<none>>") == 0;
+}
+
 /**
  * all_node_specs() - Return all definitions in the given node and all transitive children.
  * @node:      The top level node to return all definitions for.
@@ -2227,7 +2236,7 @@ static struct lookup_result *all_node_specs(struct spec_node *node,
 		    lspec->file_kind != file_kind)
 			continue;
 
-		if (!find_all && strcmp(lspec->lr.ctx_raw, "<<none>>") == 0)
+		if (!find_all && lr_is_none(&lspec->lr))
 			continue;
 
 		if (likely(!find_all && buf)) {
@@ -2263,7 +2272,7 @@ static struct lookup_result *all_node_specs(struct spec_node *node,
 		    file_kind != rspec->file_kind)
 			continue;
 
-		if (!find_all && strcmp(rspec->lr.ctx_raw, "<<none>>") == 0)
+		if (!find_all && lr_is_none(&rspec->lr))
 			continue;
 
 		if (likely(!find_all && buf)) {
@@ -2382,8 +2391,7 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
 #endif
 
 						if (!find_all &&
-						    strcmp(lspec->lr.ctx_raw,
-							   "<<none>>") == 0) {
+						    lr_is_none(&lspec->lr)) {
 							errno = ENOENT;
 							if (partial) {
 								literal_idx++;
@@ -2474,8 +2482,7 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
 #endif
 				}
 
-				if (!find_all && strcmp(rspec->lr.ctx_raw,
-							"<<none>>") == 0) {
+				if (!find_all && lr_is_none(&rspec->lr)) {
 					errno = ENOENT;
 					if (partial)
 						continue;
@@ -2539,7 +2546,7 @@ parent_node:
 
 	if (child_regex_match) {
 		/* <<none>> is the last matching entry */
-		if (strcmp(child_regex_match->lr->ctx_raw, "<<none>>") == 0) {
+		if (lr_is_none(child_regex_match->lr)) {
 			errno = ENOENT;
 			goto fail;
 		}
@@ -2927,7 +2934,7 @@ static bool hash_all_partial_matches(struct selabel_handle *rec,
 		const struct lookup_result *m = ordered[i];
 		const char *regex_str = m->regex_str;
 		uint8_t file_kind = m->file_kind;
-		const char *ctx_raw = m->lr->ctx_raw;
+		const char *ctx_raw = selabel_ctx_raw(m->lr);
 
 		if (strcmp(ctx_raw, "<<none>>") != 0)
 			any_context = true;
@@ -3057,7 +3064,7 @@ static void spec_node_stats(const struct spec_node *node)
 				   "Warning!  No matches for (%s, %s, %s)\n",
 				   lspec->regex_str,
 				   file_kind_to_string(lspec->file_kind),
-				   lspec->lr.ctx_raw);
+				   selabel_ctx_raw(&lspec->lr));
 		}
 	}
 
@@ -3076,7 +3083,7 @@ static void spec_node_stats(const struct spec_node *node)
 				   "Warning!  No matches for (%s, %s, %s)\n",
 				   rspec->regex_str,
 				   file_kind_to_string(rspec->file_kind),
-				   rspec->lr.ctx_raw);
+				   selabel_ctx_raw(&rspec->lr));
 		}
 	}
 
@@ -3106,9 +3113,10 @@ static enum selabel_cmp_result lspec_incomp(const char *stem,
 		SELINUX_INFO,
 		"selabel_cmp: mismatched %s in stem %s on literal entry %u: (%s, %s, %s) vs entry %u: (%s, %s, %s)\n",
 		reason, fmt_stem(stem), iter1, lspec1->regex_str,
-		file_kind_to_string(lspec1->file_kind), lspec1->lr.ctx_raw,
-		iter2, lspec2->regex_str,
-		file_kind_to_string(lspec2->file_kind), lspec2->lr.ctx_raw);
+		file_kind_to_string(lspec1->file_kind),
+		selabel_ctx_raw(&lspec1->lr), iter2, lspec2->regex_str,
+		file_kind_to_string(lspec2->file_kind),
+		selabel_ctx_raw(&lspec2->lr));
 	return SELABEL_INCOMPARABLE;
 }
 
@@ -3122,9 +3130,10 @@ static enum selabel_cmp_result rspec_incomp(const char *stem,
 		SELINUX_INFO,
 		"selabel_cmp: mismatched %s in stem %s on regex entry %u: (%s, %s, %s) vs entry %u: (%s, %s, %s)\n",
 		reason, fmt_stem(stem), iter1, rspec1->regex_str,
-		file_kind_to_string(rspec1->file_kind), rspec1->lr.ctx_raw,
-		iter2, rspec2->regex_str,
-		file_kind_to_string(rspec2->file_kind), rspec2->lr.ctx_raw);
+		file_kind_to_string(rspec1->file_kind),
+		selabel_ctx_raw(&rspec1->lr), iter2, rspec2->regex_str,
+		file_kind_to_string(rspec2->file_kind),
+		selabel_ctx_raw(&rspec2->lr));
 	return SELABEL_INCOMPARABLE;
 }
 
@@ -3334,7 +3343,7 @@ static enum selabel_cmp_result spec_node_cmp(const struct spec_node *node1,
 					fmt_stem(node1->stem), iter1,
 					rspec1->regex_str,
 					file_kind_to_string(rspec1->file_kind),
-					rspec1->lr.ctx_raw);
+					selabel_ctx_raw(&rspec1->lr));
 				return SELABEL_INCOMPARABLE;
 			}
 		}
@@ -3352,7 +3361,7 @@ static enum selabel_cmp_result spec_node_cmp(const struct spec_node *node1,
 					fmt_stem(node1->stem), iter2,
 					rspec2->regex_str,
 					file_kind_to_string(rspec2->file_kind),
-					rspec2->lr.ctx_raw);
+					selabel_ctx_raw(&rspec2->lr));
 				return SELABEL_INCOMPARABLE;
 			}
 		}
@@ -3565,7 +3574,7 @@ static bool spec_node_pair(const struct spec_node *sub,
 				"selabel_cmp: mismatch regex order in stem %s entry %u: (%s, %s, %s)\n",
 				fmt_stem(sub->stem), i, rspec1->regex_str,
 				file_kind_to_string(rspec1->file_kind),
-				rspec1->lr.ctx_raw);
+				selabel_ctx_raw(&rspec1->lr));
 			return false;
 		}
 
diff --git a/libselinux/src/label_file.h b/libselinux/src/label_file.h
index 418793671f44..0397d050fe55 100644
--- a/libselinux/src/label_file.h
+++ b/libselinux/src/label_file.h
@@ -702,6 +702,7 @@ static int insert_spec(const struct selabel_handle *rec,
 			.inputno = inputno,
 			.lineno = lineno,
 			.lr.ctx_raw = context,
+			.lr.ctx_orig = NULL,
 			.lr.ctx_trans = NULL,
 			.lr.lineno = lineno,
 			.lr.validated = false,
@@ -847,6 +848,7 @@ static int insert_spec(const struct selabel_handle *rec,
 			.file_kind = file_kind,
 			.any_matches = false,
 			.lr.ctx_raw = context,
+			.lr.ctx_orig = NULL,
 			.lr.ctx_trans = NULL,
 			.lr.lineno = lineno,
 			.lr.validated = false,
diff --git a/libselinux/src/label_internal.h b/libselinux/src/label_internal.h
index 3a3301e8c99e..525c6667c20d 100644
--- a/libselinux/src/label_internal.h
+++ b/libselinux/src/label_internal.h
@@ -65,12 +65,19 @@ extern void digest_gen_hash(struct selabel_digest *digest);
 
 struct selabel_lookup_rec {
 	char *ctx_raw;
+	char *ctx_orig; /* the loaded ctx_raw, once validation replaced it */
 	char *ctx_trans;
 	pthread_mutex_t lock; /* lock for validation and translation */
 	unsigned int lineno;
 	bool validated;
 };
 
+/* Another thread may swap in the validated context at any time. */
+static inline const char *selabel_ctx_raw(const struct selabel_lookup_rec *lr)
+{
+	return __atomic_load_n(&lr->ctx_raw, __ATOMIC_ACQUIRE);
+}
+
 struct selabel_handle {
 	/* arguments that were passed to selabel_open */
 	unsigned int backend;
@@ -109,9 +116,11 @@ struct selabel_handle {
 };
 
 /*
- * Validation function
+ * Validation functions
  */
 extern int selabel_validate(struct selabel_lookup_rec *contexts);
+extern void selabel_set_validated(struct selabel_lookup_rec *contexts,
+				  char *ctx);
 
 /*
  * Compatibility support
diff --git a/libselinux/src/label_media.c b/libselinux/src/label_media.c
index 1099ee6bb86c..497d0a3d9e23 100644
--- a/libselinux/src/label_media.c
+++ b/libselinux/src/label_media.c
@@ -185,6 +185,7 @@ static void close(struct selabel_handle *rec)
 		spec = &spec_arr[i];
 		free(spec->key);
 		free(spec->lr.ctx_raw);
+		free(spec->lr.ctx_orig);
 		free(spec->lr.ctx_trans);
 		__pthread_mutex_destroy(&spec->lr.lock);
 	}
diff --git a/libselinux/src/label_x.c b/libselinux/src/label_x.c
index cef5a5d4ea5b..0e05d3cd4b8d 100644
--- a/libselinux/src/label_x.c
+++ b/libselinux/src/label_x.c
@@ -215,6 +215,7 @@ static void close(struct selabel_handle *rec)
 		spec = &spec_arr[i];
 		free(spec->key);
 		free(spec->lr.ctx_raw);
+		free(spec->lr.ctx_orig);
 		free(spec->lr.ctx_trans);
 		__pthread_mutex_destroy(&spec->lr.lock);
 	}
diff --git a/libselinux/src/matchpathcon.c b/libselinux/src/matchpathcon.c
index 9a45dbd56ad9..9e9d585ebbc1 100644
--- a/libselinux/src/matchpathcon.c
+++ b/libselinux/src/matchpathcon.c
@@ -41,9 +41,9 @@ int compat_validate(const struct selabel_handle *rec,
 		    unsigned lineno)
 {
 	int rc;
-	char **ctx = &contexts->ctx_raw;
 
 	if (myinvalidcon || mycanoncon) {
+		char *ctx;
 		bool validated =
 			__atomic_load_n(&contexts->validated, __ATOMIC_ACQUIRE);
 		if (validated)
@@ -57,27 +57,33 @@ int compat_validate(const struct selabel_handle *rec,
 			return 0;
 		}
 
-		if (myinvalidcon)
-			rc = myinvalidcon(path, lineno, *ctx);
+		ctx = strdup(contexts->ctx_raw);
+		if (!ctx)
+			rc = -1;
+		else if (myinvalidcon)
+			rc = myinvalidcon(path, lineno, ctx);
 		else
-			rc = mycanoncon(path, lineno, ctx);
+			rc = mycanoncon(path, lineno, &ctx);
 
 		if (rc == 0)
-			__atomic_store_n(&contexts->validated, true,
-					 __ATOMIC_RELEASE);
+			selabel_set_validated(contexts, ctx);
+		else
+			free(ctx);
 		__pthread_mutex_unlock(&contexts->lock);
 	} else if (rec->validating) {
 		rc = selabel_validate(contexts);
 		if (rc < 0) {
+			const char *ctx = selabel_ctx_raw(contexts);
+
 			if (lineno) {
 				COMPAT_LOG(
 					SELINUX_WARNING,
 					"%s: line %u has invalid context %s\n",
-					path, lineno, *ctx);
+					path, lineno, ctx);
 			} else {
 				COMPAT_LOG(SELINUX_WARNING,
 					   "%s: has invalid context %s\n", path,
-					   *ctx);
+					   ctx);
 			}
 		}
 	} else
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 3e9496d4aed0..463e671ab724 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -46,3 +46,4 @@ test-restorecon-digest
 /test-restorecon-foreign-proc
 /test-label-init-failure
 /test-compare-order
+/test-validate-lifetime
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 4f847341e3be..11df1a4104f8 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -76,6 +76,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-foreign-proc
 	./test-label-init-failure
 	./test-compare-order ../utils/sefcontext_compile
+	./test-validate-lifetime
 
 clean:
 	rm -f test-context-level
@@ -114,6 +115,7 @@ clean:
 	rm -f test-digest-rule-order
 	rm -f test-restorecon-foreign-proc
 	rm -f test-compare-order
+	rm -f test-validate-lifetime
 	rm -f test-label-init-failure
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
@@ -258,3 +260,7 @@ test-restorecon-foreign-proc: test_restorecon_foreign_proc.c ../src/libselinux.a
 test: test-compare-order
 test-compare-order: test_compare_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
+
+test: test-validate-lifetime
+test-validate-lifetime: test_validate_lifetime.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_validate_lifetime.c b/libselinux/tests/test_validate_lifetime.c
new file mode 100644
index 000000000000..674bcde87a4f
--- /dev/null
+++ b/libselinux/tests/test_validate_lifetime.c
@@ -0,0 +1,207 @@
+/*
+ * A validation callback is allowed to free the context it receives and to
+ * hand back another one. Threads that share the handle read the context of a
+ * specification at the same time, so the loaded string has to stay usable.
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <pthread.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include "label_internal.h"
+
+#define ALIAS "system_u:object_r:alias_t:s0"
+#define CANONICAL "system_u:object_r:canonical_t:s0"
+
+static char path[256];
+static struct selabel_handle *shared;
+static const char *shared_keys[2];
+static uint8_t shared_digests[2][SHA1_HASH_SIZE];
+static const char *replacement;
+static int result;
+static unsigned calls, cases;
+
+static void *reader(void *arg)
+{
+	(void)arg;
+	for (unsigned i = 0; i < 2; i++) {
+		uint8_t digest[SHA1_HASH_SIZE];
+		assert(selabel_partial_match(shared, shared_keys[i]));
+		assert(selabel_hash_all_partial_matches(shared, shared_keys[i],
+							digest));
+		assert(!memcmp(digest, shared_digests[i], sizeof(digest)));
+	}
+	return NULL;
+}
+
+static int validate(char **ctx)
+{
+	calls++;
+	if (strcmp(*ctx, ALIAS) != 0)
+		return 0;
+	/* Freed memory may still read fine, so spoil the string first. */
+	strcpy(*ctx, "<<none>>");
+	if (shared) {
+		pthread_t thread;
+		assert(pthread_create(&thread, NULL, reader, NULL) == 0);
+		assert(pthread_join(thread, NULL) == 0);
+	}
+	freecon(*ctx);
+	*ctx = strdup(replacement);
+	assert(*ctx);
+	errno = EINVAL;
+	return result;
+}
+
+static int canoncon(const char *file, unsigned lineno, char **ctx)
+{
+	(void)file;
+	(void)lineno;
+	return validate(ctx) < 0;
+}
+
+static int quiet(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+static struct selabel_handle *open_handle(unsigned backend, const char *rule,
+					  const char *context,
+					  unsigned validating)
+{
+	FILE *fp = fopen(path, "we");
+	assert(fp && fprintf(fp, "%s %s\n", rule, context) > 0);
+	assert(fclose(fp) == 0);
+	struct selinux_opt opts[] = {
+		{ SELABEL_OPT_PATH, path },
+		{ SELABEL_OPT_VALIDATE, validating ? "1" : NULL },
+	};
+	return selabel_open(backend, opts, 2);
+}
+
+static void lookup(struct selabel_handle *h, const char *key, int type)
+{
+	char *context = NULL;
+	assert(selabel_lookup_raw(h, &context, key, type) == 0);
+	assert(strcmp(context, CANONICAL) == 0);
+	freecon(context);
+	assert(selabel_lookup(h, &context, key, type) == 0);
+	assert(strstr(context, ":canonical_t"));
+	freecon(context);
+}
+
+/* An entry validated by its first lookup keeps its loaded string intact. */
+static void test_lookup(unsigned backend, const char *rule, const char *key,
+			int type, unsigned legacy, int success)
+{
+	struct selabel_handle *h = open_handle(backend, rule, ALIAS, 0);
+	if (!h && errno == ENOTSUP)
+		return;
+	assert(h);
+	h->validating = !legacy;
+
+	const char *loaded = h->func_lookup(h, key, type)->ctx_raw;
+	if (backend == SELABEL_CTX_FILE) {
+		shared = h;
+		shared_keys[0] = key;
+		shared_keys[1] = "/dir";
+		for (unsigned i = 0; i < 2; i++)
+			assert(selabel_hash_all_partial_matches(
+				h, shared_keys[i], shared_digests[i]));
+	}
+
+	char *context = NULL;
+	replacement = CANONICAL;
+	calls = 0;
+	result = -1;
+	errno = 0;
+	assert(selabel_lookup_raw(h, &context, key, type) < 0);
+	assert(errno == EINVAL);
+	assert(strcmp(loaded, ALIAS) == 0);
+
+	result = success;
+	lookup(h, key, type);
+	lookup(h, key, type);
+	assert(calls == 2);
+	assert(strcmp(loaded, ALIAS) == 0);
+
+	shared = NULL;
+	selabel_close(h);
+	cases++;
+}
+
+/* Matching and the digests go by the context that lookups return. */
+static void test_open(const char *rule, const char *key)
+{
+	uint8_t expected[SHA1_HASH_SIZE], digest[SHA1_HASH_SIZE];
+	struct selabel_handle *h;
+	char *context = NULL;
+
+	result = 0;
+	h = open_handle(SELABEL_CTX_FILE, rule, CANONICAL, 1);
+	assert(h);
+	lookup(h, key, 0);
+	assert(selabel_hash_all_partial_matches(h, "/dir", expected));
+	selabel_close(h);
+
+	replacement = CANONICAL;
+	h = open_handle(SELABEL_CTX_FILE, rule, ALIAS, 1);
+	assert(h);
+	assert(selabel_hash_all_partial_matches(h, "/dir", digest));
+	assert(!memcmp(digest, expected, sizeof(digest)));
+	lookup(h, key, 0);
+	selabel_close(h);
+
+	replacement = "<<none>>";
+	h = open_handle(SELABEL_CTX_FILE, rule, ALIAS, 1);
+	assert(h);
+	assert(selabel_lookup_raw(h, &context, key, 0) < 0 && errno == ENOENT);
+	selabel_close(h);
+	cases += 3;
+}
+
+static void test_all(unsigned legacy)
+{
+	static const char *const rules[] = { "/dir/sub/file", "/dir/sub/.*" };
+
+	for (unsigned i = 0; i < 2; i++) {
+		test_lookup(SELABEL_CTX_FILE, rules[i], "/dir/sub/file", 0,
+			    legacy, 0);
+		test_open(rules[i], "/dir/sub/file");
+	}
+	test_lookup(SELABEL_CTX_MEDIA, "key", "key", 0, legacy, 0);
+	test_lookup(SELABEL_CTX_X, "property key", "key", SELABEL_X_PROP,
+		    legacy, 0);
+	test_lookup(SELABEL_CTX_DB, "db_table key", "key", SELABEL_DB_TABLE,
+		    legacy, 0);
+}
+
+int main(void)
+{
+	char dir[] = "/tmp/selinux-validate-lifetime-XXXXXX";
+	assert(mkdtemp(dir));
+	snprintf(path, sizeof(path), "%s/contexts", dir);
+	union selinux_callback cb = { .func_log = quiet };
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	cb.func_validate = validate;
+	selinux_set_callback(SELINUX_CB_VALIDATE, cb);
+
+	test_all(0);
+	/* A positive result counts as success too and must be final. */
+	test_lookup(SELABEL_CTX_MEDIA, "key", "key", 0, 0, 1);
+
+	set_matchpathcon_canoncon(canoncon);
+	test_all(1);
+
+	assert(unlink(path) == 0);
+	assert(rmdir(dir) == 0);
+	printf("validate-lifetime: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

