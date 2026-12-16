Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437733;
	b=U1WolOrRKw3ZcxqZX5qk49P93HBI+IhQ3Fvc6GLUrd5TvgpOQ4wwpggLZs4+FArs+0qz
	 hQQZVC2cvZXXy4P1RHahJTX4prrNavCYYR4B8haQc7TnNoA9EmsZarQAK8PKBM6WJDupf
	 i7BYaMulZfgHKiY/PgfyhkSZvn22zBclh6BN3liO+A1Dj70No3HThVDdDCKKkjo4f7Xqj
	 71wqUTXqWFcd7GWHxDyTGWEpvr39fPfFZ/d4Z/wOJnzsU3xIQLP3RhovBdefasTRth/Fz
	 ftkLXpzqdBVbd8N0hdQlDtWjKn3BClEH0bWLaPxQ/7TGX0ML88IV5Yvad+x5QDc6Ziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=30ygGAgu6SHlhoshutJUOYLr7zV04Hhl3dNQN+DkcRQ=;
	b=dRhSG5Dn+77KOzK0cvXcD1W86jwRLB8wVY9v4sNzXUPLA/1E6aTCA3H0ide+N46HEKCO
	 AjfhlQFKgfsPe0SRH0cEoltt7fROsq3hbMv9fjQNsI1hwrpMz0j2WL564JERdc2nQ6Wtk
	 KsyMC3T7lBkxfJzcNJkdEi77zVPRvLGAOI6suWdMV5M9KdU4jZ1+Ea5vKINelMxZD1sr3
	 va1JcPi3yS0GvyhgomBLa+RCre98e0kA24TIuyZZupz4ouRIjeS+IP1GQ7u+om/U9AZK7
	 GLoA3vMPOCcjUrIFLqDW9Mc/s1jgI7g2bVNvidPkPh33a12+R86T8fM33E9DxYtoJkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FTGVfSp;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B680B606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B680B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FTGVfSp
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-920fed989b2so18485776d6.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437732; x=1798042532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30ygGAgu6SHlhoshutJUOYLr7zV04Hhl3dNQN+DkcRQ=;
        b=0FTGVfSpUWLhHbjoKENVP0eGOT5YqzZRwgrUBHYp5nhUOSAdv0VrkxVxDCdmaY3JBj
         s8WSWK8WdOo/EAoToAAav+ic5D9iLorb3GOrL0gQmrzEr9dcDYMuSvvqO5kFEmgXHP9I
         k55snOFo9nQTF90V7Yihl4f3f7CAM0L4kXa2nahfYaBoI//Af7iJI0YzdcfSbT4TUROp
         kOknOFMDK8ENMdVpwYUFTyXQZo2hpSHmS+yYIbtgLq0TmQpMQ8KKi01Bv8Z+gxlkRnFF
         vRmXBLd0rbpr7F18pk8/d7+jD1V5sZhy7NuBNWQGsvT1FGoSiGIUCnsWBPnbJL9BACQX
         P2IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437732; x=1798042532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=30ygGAgu6SHlhoshutJUOYLr7zV04Hhl3dNQN+DkcRQ=;
        b=me7Oj4Yb55gpgGkU2s8isBD6YUoBaNQb03GHq5K3G5K6n1BGTMOwFKpMF0R0VX88ml
         fIhEFuyVelXqBqmZZf44iHCm01fMWVjc21BmQ+AjQywM1tID1+uftpzhCb8WMpM3cTZe
         1cb38U/ZPZ9DIDXFM/GQpTAlzGfpzV5mgqUOCNGN6V5qig9Eo8j31miPVC/MIDJKkzs2
         hYv0CwEfitJgyt7em6EvtGyVVpSKfX2AozAQaYCMuX/Gt/PZY5SO63SuLl3M3xeIrhdI
         XE0RVAhE+SjEOyFWhDYG16SLF2F2HHZRymQUgMDGiGReckVPVydyi+3Euof047LThYlL
         ubiQ==
X-Gm-Message-State: AB4q+uEMuTAHAvycoCi+7FFu/wZl/6/TSjMfF7blFLXB5WDMO/9rv2T+
	M0a+W2N2OlsY69yjgYg/ceiD7r3OAicdQo49+95HOi/LRZV69j3cgZpxEi34Dn2n
X-Gm-Gg: AZFdTZeyWNCXSp2nlFYeJlKvRmVaapfTOqV1fyOkiwEHfZV0phsyjhixZGLOUIp+uCB
	z/4PYLoP4vRIFQF0ojMgn2R6zLs7VrL0J9XL2SXyVUt8MZDCGsn7HU6KNCnmhXP99xikcTGldoq
	S2PNHlSUdE2Xekpg1fPoPzYL/U0VG5j/Pve8zItwj7UEPwDrgt2e4oSGJpKAyL31Hpgq0fcRBxu
	+zk11gVwZgw01bFHs4KkCI3ZBWbuxxPWqbMbExiw8JvtqC35kc2d6dMCh/uYNmkIAF1UkvtCN3W
	COn7YuJhIBq7MP2Sp0qJZDE99Ei8p/8WmtKyNiUz1aPnseFxt60HfbtuDd5DnZbJ9x2fpn0hr7A
	dL3ESZGblq3Vgyu963lcBjB8mZHoL3aNHK5Y+zxLj6eGrggyWYXxW/I0Ihvtwi9gsiSn0X46aw+
	1mcF1s5aagabtoRQGgDQwcqkSdgJO+87qA/fg+I33mUHai+dyZo6yBpNW1I2N4WlXh5apZiOfex
	9DAAtzU6Z8gekBK52+rkrJOo1iZeUaBAl43yuT8Yonx7nQwQK28PcvifYgjVldZ5u+5MVdCjSnF
	EoVpyMLuaJztR2GI/BowxSp8mGJ6++M28Jn7tu+GJdVw0Pz9Xvbed85VbORMLMpcqxSL4N1WzlL
	19/3RDIKs95VJOr7b5vt5RZ9Dtz9wLcWG8XG/xCsMxf/h8WPeqzqtt2wzIyqCslxG6JW/oFryop
	uYRWI2FlWu8GJfQuifNyF3XC4b8NlJi1jE+LBjzQx9JK1iQQXR9An58yIKpJaG9ie4inWg
X-Received: by 2002:a05:6214:448c:b0:923:e30e:e80e with SMTP id 6a1803df08f44-924359a793fmr53069876d6.58.1797437731548;
        Wed, 16 Dec 2026 08:15:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 06/34] libselinux: use only the file that loaded after a file_contexts fallback
Date: Wed, 16 Dec 2026 11:14:41 -0500
Message-ID: <20261216161510.920406-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

process_file() first loads the newer of a file_contexts file and its
.bin. If that fails, it loads the other one. Both attempts add their
entries to the tree of the handle, so when a text file is malformed, the
entries before the bad line stay and are merged with those of the .bin
that is then used. selabel_open() succeeds, and a path gets the context
of an entry that exists only in the rejected file. A handle that
validates its entries can instead fail, because it finds the entries that
both files have twice.

Load each attempt into an empty tree and move the entries into the
handle only once the file and its digest have been processed. The first
file becomes the tree as it is, so only the .homedirs, .local and
additional files are merged, as .bin files were before. Extend the merge
to entries that were not loaded from mmap: their strings have an owner,
and their child nodes are not sorted yet.

If moving the entries runs out of memory, fail instead of trying the
other file, as some of them might have been moved. Adjust
test_label_merge, which expected a second attempt to add the rest.

Add test_label_fallback with a malformed text file newer than a valid
.bin, as main and as .local file.

Fixes: ba9bb2ebcb28 ("libselinux: correct error path to always try text")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c            | 114 +++++++++++++++---
 libselinux/tests/.gitignore            |   1 +
 libselinux/tests/Makefile              |   6 +
 libselinux/tests/test_label_fallback.c | 158 +++++++++++++++++++++++++
 libselinux/tests/test_label_merge.c    |   7 +-
 5 files changed, 265 insertions(+), 21 deletions(-)
 create mode 100644 libselinux/tests/test_label_fallback.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 52f65dd0fc23..76c7cfc021cc 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -234,15 +234,13 @@ out:
 	return rc;
 }
 
-static int merge_mmap_spec_nodes(struct spec_node *restrict dest,
-				 struct spec_node *restrict source)
+static int merge_spec_nodes(struct spec_node *restrict dest,
+			    struct spec_node *restrict source)
 {
 	/* Nodes should have the same stem */
 	assert((dest->stem == NULL && source->stem == NULL) ||
 	       (dest->stem && source->stem && dest->stem_len &&
 		source->stem_len && strcmp(dest->stem, source->stem) == 0));
-	/* Source should be loaded from mmap, so we can assume its data is sorted */
-	assert(source->from_mmap);
 
 	/*
 	 * Merge literal specs
@@ -274,6 +272,8 @@ static int merge_mmap_spec_nodes(struct spec_node *restrict dest,
 			/* Cleanup moved source */
 			for (uint32_t i = 0; i < source->literal_specs_num;
 			     i++) {
+				source->literal_specs[i].regex_str = NULL;
+				source->literal_specs[i].literal_match = NULL;
 				source->literal_specs[i].lr.ctx_raw = NULL;
 				source->literal_specs[i].lr.ctx_trans = NULL;
 			}
@@ -318,6 +318,7 @@ static int merge_mmap_spec_nodes(struct spec_node *restrict dest,
 
 			/* Cleanup moved source */
 			for (uint32_t i = 0; i < source->regex_specs_num; i++) {
+				source->regex_specs[i].regex_str = NULL;
 				source->regex_specs[i].lr.ctx_raw = NULL;
 				source->regex_specs[i].lr.ctx_trans = NULL;
 				source->regex_specs[i].regex = NULL;
@@ -355,9 +356,13 @@ static int merge_mmap_spec_nodes(struct spec_node *restrict dest,
 			if (!new_children)
 				return -1;
 
-			/* Since source is loaded from mmap its child nodes are sorted */
 			qsort(dest->children, dest->children_num,
 			      sizeof(struct spec_node), compare_spec_node);
+			/* The child nodes of a node loaded from mmap are sorted */
+			if (!source->from_mmap)
+				qsort(source->children, source->children_num,
+				      sizeof(struct spec_node),
+				      compare_spec_node);
 
 			for (iter_dest = 0, iter_source = 0,
 			    new_children_num = 0;
@@ -374,8 +379,8 @@ static int merge_mmap_spec_nodes(struct spec_node *restrict dest,
 				if (r == 0) {
 					int rc;
 
-					rc = merge_mmap_spec_nodes(
-						child_dest, child_source);
+					rc = merge_spec_nodes(child_dest,
+							      child_source);
 					if (rc) {
 						free(new_children);
 						return rc;
@@ -1088,7 +1093,7 @@ end_arch_check:
 		data->root = root;
 		root = NULL;
 	} else {
-		rc = merge_mmap_spec_nodes(data->root, root);
+		rc = merge_spec_nodes(data->root, root);
 		if (rc)
 			goto err;
 
@@ -1277,6 +1282,70 @@ static FILE *open_file(const char *path, const char *suffix, char *save_path,
 	return fp;
 }
 
+static void free_mmap_areas(struct mmap_area *area)
+{
+	while (area) {
+		struct mmap_area *next = area->next;
+
+		munmap(area->addr, area->len);
+		free(area);
+		area = next;
+	}
+}
+
+/* Free the entries of a file that have not been published. */
+static void discard_staged(struct saved_data *staged)
+{
+	int saved_errno = errno;
+
+	if (staged->root) {
+		free_spec_node(staged->root);
+		free(staged->root);
+	}
+	free_mmap_areas(staged->mmap_areas);
+	*staged = (struct saved_data){};
+	errno = saved_errno;
+}
+
+/*
+ * Move the entries of a completely loaded file into the handle. On failure
+ * some of them might have been moved, so the handle must not be used.
+ */
+static int publish_staged(struct saved_data *data, struct saved_data *staged)
+{
+	uint64_t num_specs;
+	struct mmap_area **tail;
+	int rc = 0;
+
+	if (__builtin_add_overflow(data->num_specs, staged->num_specs,
+				   &num_specs)) {
+		discard_staged(staged);
+		errno = EOVERFLOW;
+		return -1;
+	}
+
+	/* Entries of either tree may point into these from here on. */
+	for (tail = &staged->mmap_areas; *tail; tail = &(*tail)->next)
+		;
+	*tail = data->mmap_areas;
+	data->mmap_areas = staged->mmap_areas;
+	staged->mmap_areas = NULL;
+
+	if (data->num_specs == 0) {
+		struct spec_node *root = data->root;
+
+		data->root = staged->root;
+		staged->root = root;
+	} else {
+		rc = merge_spec_nodes(data->root, staged->root);
+	}
+	if (!rc)
+		data->num_specs = num_specs;
+
+	discard_staged(staged);
+	return rc;
+}
+
 static int process_file(const char *path, const char *suffix,
 			struct selabel_handle *rec, const char *prefix,
 			struct selabel_digest *digest, uint8_t inputno)
@@ -1286,13 +1355,18 @@ static int process_file(const char *path, const char *suffix,
 	struct stat sb;
 	FILE *fp = NULL;
 	char found_path[PATH_MAX];
+	struct saved_data *data = rec->data;
 
 	/*
 	 * On the first pass open the newest modified file. If it fails to
 	 * process, then the second pass shall open the oldest file. If both
-	 * passes fail, then it's a fatal error.
+	 * passes fail, then it's a fatal error. Each pass loads into an empty
+	 * tree of its own, so that a file that fails to process leaves no
+	 * entries behind.
 	 */
 	for (i = 0; i < 2; i++) {
+		struct saved_data staged = {};
+
 		fp = open_file(path, suffix, found_path, sizeof(found_path),
 			       &sb, i > 0);
 		if (fp == NULL)
@@ -1304,6 +1378,13 @@ static int process_file(const char *path, const char *suffix,
 			return -1;
 		}
 
+		staged.root = calloc(1, sizeof(*staged.root));
+		if (!staged.root) {
+			fclose_errno_safe(fp);
+			return -1;
+		}
+		rec->data = &staged;
+
 		if (rc == 2) {
 			COMPAT_LOG(
 				SELINUX_INFO,
@@ -1318,6 +1399,8 @@ static int process_file(const char *path, const char *suffix,
 					       inputno);
 		}
 
+		rec->data = data;
+
 		if (!rc)
 			rc = digest_add_specfile(digest, fp, NULL, sb.st_size,
 						 found_path);
@@ -1325,7 +1408,9 @@ static int process_file(const char *path, const char *suffix,
 		fclose_errno_safe(fp);
 
 		if (!rc)
-			return 0;
+			return publish_staged(data, &staged);
+
+		discard_staged(&staged);
 	}
 	return -1;
 }
@@ -1886,7 +1971,6 @@ finish:
 static void closef(struct selabel_handle *rec)
 {
 	struct saved_data *data = (struct saved_data *)rec->data;
-	struct mmap_area *area, *last_area;
 
 	if (!data)
 		return;
@@ -1897,13 +1981,7 @@ static void closef(struct selabel_handle *rec)
 	free_spec_node(data->root);
 	free(data->root);
 
-	area = data->mmap_areas;
-	while (area) {
-		munmap(area->addr, area->len);
-		last_area = area;
-		area = area->next;
-		free(last_area);
-	}
+	free_mmap_areas(data->mmap_areas);
 	free(data);
 	rec->data = NULL;
 }
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 38b3abd51d7a..ae6f10bdd4af 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -20,5 +20,6 @@ test-restorecon-digest
 /test-descendant-oom
 /test-regex-context-lifetime
 /test-context-level
+/test-label-fallback
 /test-avc-stale-locks
 /test-check-access-unknown
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 7b4e9fba2529..110db0bf9274 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -34,6 +34,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-xdev
 	./test-label-init-oom
 	./test-label-merge ../utils/sefcontext_compile
+	./test-label-fallback ../utils/sefcontext_compile
 	./test-substitution-hash
 	./test-substitution-restorecon
 	LD_LIBRARY_PATH=../src ./test-readable-fallback ../utils/sefcontext_compile
@@ -55,6 +56,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 clean:
 	rm -f test-context-level
 	rm -f test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs
+	rm -f test-label-fallback
 	rm -f test-load-policy-version
 	rm -f test-auxiliary-duplicates
 	rm -f test-android-specfiles android-label.o android-backend.o
@@ -76,6 +78,10 @@ test-label-init-oom: test_label_init_oom.c ../src/libselinux.a
 test-label-merge: test_label_merge.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -I../src -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=reallocarray $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-label-fallback
+test-label-fallback: test_label_fallback.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
diff --git a/libselinux/tests/test_label_fallback.c b/libselinux/tests/test_label_fallback.c
new file mode 100644
index 000000000000..31583ce64bde
--- /dev/null
+++ b/libselinux/tests/test_label_fallback.c
@@ -0,0 +1,158 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+
+/*
+ * When the newer of a file_contexts file and its .bin cannot be processed,
+ * the other one is used instead.  None of the entries of the rejected file
+ * may be left in the handle then.
+ */
+
+#define GENERIC "system_u:object_r:default_t:s0"
+#define REJECTED "system_u:object_r:shadow_t:s0"
+
+static const char *compiler;
+
+static int validate(char **context)
+{
+	(void)context;
+	return 0;
+}
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+static void put(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "we");
+
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+static void compile(const char *path)
+{
+	pid_t pid = fork();
+	int status;
+
+	assert(pid >= 0);
+	if (!pid) {
+		execl(compiler, compiler, path, (char *)NULL);
+		_exit(127);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+}
+
+static void check_lookup(struct selabel_handle *handle, const char *path,
+			 const char *expected)
+{
+	char *context = NULL;
+
+	assert(selabel_lookup_raw(handle, &context, path, S_IFREG) == 0);
+	assert(!strcmp(context, expected));
+	freecon(context);
+}
+
+/*
+ * local: the rejected file is the .local file instead of the main one.
+ * marker: the entry of the rejected file only, a literal or a regex.
+ */
+static void run_case(bool local, const char *marker, bool validating)
+{
+	char dir[] = "/tmp/label-fallback-XXXXXX";
+	char fc[64], file[80], bin[96], text[512];
+	const struct timespec newer[] = { { 2000000000, 0 },
+					  { 2000000000, 0 } };
+	const struct selinux_opt opts[] = {
+		{ SELABEL_OPT_PATH, fc },
+		{ SELABEL_OPT_VALIDATE, validating ? "1" : NULL },
+		{ SELABEL_OPT_DIGEST, "1" },
+	};
+	struct selabel_handle *handle;
+	unsigned char *digest;
+	char **files;
+	size_t digest_len, files_num;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(fc, sizeof(fc), "%s/fc", dir) > 0);
+	assert(snprintf(file, sizeof(file), "%s%s", fc, local ? ".local" : "") >
+	       0);
+	assert(snprintf(bin, sizeof(bin), "%s.bin", file) > 0);
+
+	put(fc, "/.*\t" GENERIC "\n");
+	put(file, "/.*\t" GENERIC "\n/sub/kept\t" GENERIC "\n");
+	compile(file);
+
+	/* Newer, with entries of its own before a line that is malformed. */
+	assert(snprintf(text, sizeof(text),
+			"/.*\t" GENERIC "\n%s\t" REJECTED "\n/malformed\n",
+			marker) > 0);
+	put(file, text);
+	assert(utimensat(AT_FDCWD, file, newer, 0) == 0);
+
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 3);
+	assert(handle);
+	check_lookup(handle, "/marker", GENERIC);
+	check_lookup(handle, "/sub/marker", GENERIC);
+	check_lookup(handle, "/sub/kept", GENERIC);
+	assert(selabel_digest(handle, &digest, &digest_len, &files,
+			      &files_num) == 0);
+	assert(files_num == (local ? 2 : 1));
+	assert(!strcmp(files[files_num - 1], bin));
+	selabel_close(handle);
+
+	/* Without the .bin there is nothing to fall back to. */
+	assert(unlink(bin) == 0);
+	errno = 0;
+	assert(!selabel_open(SELABEL_CTX_FILE, opts, 3));
+	assert(errno == EINVAL);
+
+	assert(unlink(file) == 0);
+	assert(!local || unlink(fc) == 0);
+	assert(rmdir(dir) == 0);
+}
+
+int main(int argc, char **argv)
+{
+	static const char *const markers[] = { "/marker", "/marker.*",
+					       "/sub/marker", "/sub/marker.*" };
+	unsigned int cases = 0;
+
+	assert(argc == 2);
+	compiler = argv[1];
+	selinux_set_callback(SELINUX_CB_LOG, (union selinux_callback){
+						     .func_log = log_callback,
+					     });
+	selinux_set_callback(SELINUX_CB_VALIDATE,
+			     (union selinux_callback){
+				     .func_validate = validate,
+			     });
+
+	for (unsigned int local = 0; local < 2; local++) {
+		for (unsigned int i = 0;
+		     i < sizeof(markers) / sizeof(markers[0]); i++) {
+			run_case(local, markers[i], false);
+			run_case(local, markers[i], true);
+			cases += 2;
+		}
+	}
+	printf("Label file fallback: %u cases passed.\n", cases);
+	return 0;
+}
diff --git a/libselinux/tests/test_label_merge.c b/libselinux/tests/test_label_merge.c
index 0f67fbbf109e..cd056dfac783 100644
--- a/libselinux/tests/test_label_merge.c
+++ b/libselinux/tests/test_label_merge.c
@@ -103,9 +103,10 @@ static void run_case(const char *compiler, bool regex, bool nested,
 	fail_at = persistent ? 2 : failure;
 	struct selinux_opt opt = { SELABEL_OPT_PATH, base };
 	struct selabel_handle *handle = selabel_open(SELABEL_CTX_FILE, &opt, 1);
-	assert(faults == (failure ? (persistent && !keep_text ? 2 : 1) : 0));
-	if (persistent && !keep_text)
-		assert(handle == NULL);
+	/* A merge that failed might have moved entries: no second attempt. */
+	assert(faults == (failure ? 1 : 0));
+	if (failure)
+		assert(handle == NULL && errno == ENOMEM);
 	else
 		check_handle(handle, prefix);
 	fail_at = 0;
-- 
2.56.1

