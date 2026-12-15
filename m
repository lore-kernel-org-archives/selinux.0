Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365398;
	b=iiYveaGScOSDXWvSdhkffUU02AUlEgL8OLCaKdaWZrNaJKJZpUbH3dvlJAWQxpIlaubg
	 cZAWI49P+E+nZeKw8gbxbR9MoTlvk1P8udMbtAZe1fG+KjYOBI7RACZJQIeurcGK/xp1s
	 WkkC1SrTsyGOunbKDCv8SPvUmm5eyWT5iJX3x537cGvZ1YXbBaM15zHXMsoEVY4zsP5RW
	 lpZCmp0PNgPS3kXmjWA1MlTYro5E4MHjgB7EzS/u7i8xphs8J31KTSg/G+Pz1U1qsp1jV
	 zLW1pN2RUv1HMemAXE5hwy1DEPdGeIocIBtA2EocYkzws3fegWIyev+pe2Lnc/Wpv8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=30ygGAgu6SHlhoshutJUOYLr7zV04Hhl3dNQN+DkcRQ=;
	b=CWAdvUIPoSv2e0lMUaVBF0p1n1HPwbSrc9RCfErX0Git15B+GN9FXDoNEX74FZeogzbV
	 xHVigRBvcUgfnVJktgJ2vbLQ1mAQeZ+QLNqte2slt885pyxCnI5URWXC9r3o1cOjPK8iR
	 to961uVJEmceJmkqFxbS/65SEb3x7WSdWb6tGy31fb3obXhs+2M3hIW10X2iXBWROSeka
	 ddGzNkZY0NCMpNi/G0bmkQydOnCGUwOmuh+fu8wku8aLy36+Ql6XQtx/ED9HFFqxJO5D2
	 9CXFYFeoq+iecN73yA0AEJRzqmdwW5aLJPNB8BTWHe/5vAiRESwxV02Ce+M6W4OTHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReDSBEqG;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537C4606A322
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReDSBEqG
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c71ef500aso87674685a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365397; x=1797970197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30ygGAgu6SHlhoshutJUOYLr7zV04Hhl3dNQN+DkcRQ=;
        b=ReDSBEqGLRJCvVE/Ymt6XRRDCerq9ds/tyo3yqzr0pJwujg6f2YwKIdAzHb2Wb+haH
         0+yUeLYa6S4KQ653Z89qavu7TZ2Bc/TkZnxWmTqShckqeeG71Od+hZw4FB7ggWZ6dx8Y
         Am2UNSUE/U5u6/H/V4b4gokCUoC7AkLXHuppWyrRZJ7xSXaildkuJ0HJ8SSqhixB3Bzb
         mBx8OWkdQL5dkZf4GpAeDp3HAUm/5dMda/Shr0HSpvSz1DOUVg4hnGlbTPo3eTIvSUAF
         dgE3PofKhbjmyRFQMIcB0aGu/SYNFlaA92fFYDJbG3101UR0hLTEIuwhJX3lE0MpvaZD
         rdNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365397; x=1797970197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=30ygGAgu6SHlhoshutJUOYLr7zV04Hhl3dNQN+DkcRQ=;
        b=AwYEJq/MPOe17iPeUCI+AgGQiaRd6zRrTb5/2vUH9TtnN2jgis74m/Q8GJoOJyHf6n
         MJv0ecaJYTQiJKHJAjK0LRxegSdPwpYYEFg1iSy9P+W4FgQwfP+lbPlQTWN3R5t+E0XB
         t6X7R8tTPi06ku3QFoK6+a+LuNo1fYq/rOp/ppwCtFUg6OKpp8SMLganW0V0PwM1ZX6b
         StB9LGNVqBYbOBn6M1MNRWd/H3/ijhJsZKsm7zgWsCMVgVRyP7Dvi7CmoKhtXoHwJ/oM
         HwCkadhB0srC3jC6AcV142dmv+bh4G69jJ0Q4dyjKdUp/e9HDcllYyggtrRC8yB4rF3T
         eEgQ==
X-Gm-Message-State: AB4q+uH+GbdsVk95F4e60Ohzn1wa69IO4TwFwJv/R7Hsh6srKegMDeU1
	2utIWyo00Y5w6oUGXqhR5rak0dcoFPuiHFYq9KyASVgRwZJB2U982+ajp3c5WEjb
X-Gm-Gg: AZFdTZfNRqhrmHa5jcDGCj/3rYROobJhzXlwkSemEjmAN+yGVRLCwOYe+GjEle+DER7
	eG7BtYP4b7Jfd/k06E4E6PF35dTA2K3ofzKWtZXRqAAt0b8VHVqUj3lD75P80O30MN4CLxodwBo
	9DSeR9plQzXuHdjUyWrUFA1cYLqiEQXMR6UIObZSmYiGPwFBa3tjV8ls0/BccTmTEnOpmU1MLOU
	A2Rni69FY8Ht6QVMoI3+ZJUI0L9ns8eb0MIHScHvsejU8gF3a378jAdPR4wy7ZUF4XGVzSzIybN
	PCrBNMDs15Tzh76cB/Sn57P4l2oVy0eRNdpKyoAwKdUEuwNQlCsXqf4hhMkP5mJhqSO7XhKfF+5
	eVJPV1Ljqc+ZkDc7vMpUV1T131cj8ga8HUqbFkn/rCQ8t3E4VsKrQi/zVmsQt+e77yaTDtx1bp+
	YGgS6YZMDxFpQQFm8hIWzJn8CvrLZkkVtPklbuwtB/HAMfVKMmkdYaraGhy88d2DgpF27TWOh3u
	S7kKm/k1tuWmIatANjkgn24e/z68Ag5Xxxksxh90Dm4HK19GxYRZidYBdx258EYlB2l9GsAYNIE
	pe95dOfyx1zwQGDi4guZQ/H8uCRn6z8sJTpI0rYEVPyf+gDddlT/Fm1zmtJGuNCi8oxywbQKu1B
	trOfkeQ1aw1A++2jnee26Gzb5SG2BrOW2+ugmdCZ99HMEWJDX8R7XBsqXdDfPW5dtf9KsYc6Fwo
	8gcWTOTOT7S5HKm9JRkhHPmgQ1BVlhtqVXdX2++dndYyIfK0w5xAcHBGt8WRvybL+G0bMV
X-Received: by 2002:a05:620a:1332:b0:94c:9080:f083 with SMTP id af79cd13be357-94d463d0412mr46925685a.36.1797365396940;
        Tue, 15 Dec 2026 12:09:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 06/42] libselinux: use only the file that loaded after a file_contexts fallback
Date: Tue, 15 Dec 2026 15:09:01 -0500
Message-ID: <20261215200938.397364-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

