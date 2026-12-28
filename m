Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492176;
	b=OOsALmOysKD0GNEd49PjvMsjKwVAJJ8x73ER40GZucg4X+OzGURsdTk9oE+XKDtppdz/
	 JARQrDWa+JhjPxNFyH6sGKQuBfiw+BC0C7kJZYk9BJu1v00veTlz+e3mzVdFGfxggrfMz
	 2ejf1z/6JgmyYQOhPYfSiDUCtx+3q/LNtqoE4WqQf07JAkx2kTXjanuf9Lyeg1BXQc8CY
	 uuzEYJRPqfAkWodm8Ov25J69fWotkvJ5rOKNSc4Cc9G+lDse6trdIcesOzboojsEq3omt
	 3N/ZLQtrfMupMkkF6yFLzH59TTlXnVWc67zgRrKmzBFd9GA/CPpa7W4zfVv8NGfehyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MmKG2nDDd5X7oA1TFLuqLG8vhRbgCQv+4OzvxloHwjg=;
	b=gOVW3OgtB3xl6j6BAgs8BFiSyDTULbU/iCJsiZS5pE4Zgq83A3CD9F0eELoS+wi88jF7
	 3cmDHoDPImb5hrY7yWDSiX2GnBXnLCEFUOMBZ8UA0M9S9jPG1THI4HdGAtYNyWnxe9t7F
	 LylMVmVr56KQPeAuBROvb6wIXi2eF0p4N1HhsUzn51kq4FWkXNh34npKDbXgWIDNBtAKn
	 y9ylTK+Dv6+hP4J3j99OYXd+xlu0ejejVCeck+z6NPMyZcZHN6XhJyzDkLlbPKyD3PbU3
	 TZmxfEYAluS/dQvuGvBvLk0C3SmySR2uxkTKHhRt34UJaLaU+InTNr5ijVaZTLtf//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aR9u0gwF;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425D4606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425D4606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aR9u0gwF
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-951589aea94so579526685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492175; x=1799096975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmKG2nDDd5X7oA1TFLuqLG8vhRbgCQv+4OzvxloHwjg=;
        b=aR9u0gwF4ez46GSHzdPhi72GMS5KR2zdt9O2ibPPwkMnyITnZ6WwhOnHh1W49Wvmu7
         3ox1wYSKRLDjOg1qleyJrGvWJcIg5tQAv/DxvdMoka2aYu307qKQ7SBB5MNlffX0q7zh
         ejF6Uc1sAFSKIWuPJk+g2E0+JSm0N3YFryqqvVynTEa0tzN8HVl7dE7yUPFgogLcc4Qp
         NaLLKLJS/6lZfDE0h50747T+TJojprYwEa6nK/8i7qxx5c76p5krj5XUqAYzGcHTSwH+
         f0Yms+Qe/1yED7VLMbSUCVtOP31ZskAF95N0sRr+V8KTfHzipcRjpJ/xww2jvIMlFLbc
         U+qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492175; x=1799096975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MmKG2nDDd5X7oA1TFLuqLG8vhRbgCQv+4OzvxloHwjg=;
        b=DPoQHbduu9mo/RZbND3ACfXp/Fh1j9pzN0RQYPWgGzfrPpEpm3aAdrxRRCQKxgcAer
         fLTwt0MPc0pCX26D/M9u8418PiJluiW0MMYKXo3gH7S79POqnWWQz0iDXex1JqLJj1va
         o6O6uYMpCeszQq/nv4Dwk7EO3sG2o+s+m0XER9pBQGXfT1gH+p8EHyI/Kqt4tPkvAHCF
         7oxLBiyGFhE5+bOmwMrw7BdUrIzTKZOVqmwCg95vHUduNNPPONR6vqcr99T+5hYBFzwq
         Gz/+yqBeskzytKbERnhnw6aZn9r8XCqMqxIJHLJGgVrPgn1BHBrvW5n67uWV+pGeaBex
         qSFA==
X-Gm-Message-State: AB4q+uFRdKDgbnxe/L1mjcH8cL2ip5VvddWJbsr6ZyS+BSCERqKvLFHq
	jpRy0Bh1G0t9JWpaFKk8ZuGMYN+DqpIDuvKHQo/2JErN7ZrOMwd28mp+Ly2XQF03
X-Gm-Gg: AZFdTZdyFJBDf1q9EU1F5sRqkXlSQiGjfOamVCg9VG9LVBaMF/PpdPnzTpiEuewpQCC
	DQSub9gJayOzwzWiErZvFXZ9IM0MUOWfiW3kQriDh8uE6+QlBey1KCs3Va9nWXKFJnVawixMKHa
	7eQF8RqhIXcJmcNJxAKOBpKqGoHdqgXF3EK8cjER9CB08jntIer1YhAikmU+4FM5dX1UvUtXckK
	HzIQRfJbvYexaQC3/gh4xyy0+ZZTAZeZzOZjKGbkZd+8PkjRFxXF1tbZ81ibs7qIKvJaMsHVjYi
	+KCS/OKVLGl+5qWZVWTyqmYZy+4cgF7MHhREV18A0o3JZBThp8c4V4KcXHCexagTex1/wU3YoMX
	bO97xtj2vT+Qxp1NcDwL0YyqfJ3lQkGCHvhmWkbtnuz7GBcqLR9/Baj7M+WZc/X2U10M93dPHlP
	jjOEBTaYr9L7zBzeCSc83ARLcmC0gcCwWIjSvTT1eWKHtarFNg7HoCIgNRUcBYLtXWLD12wcjCi
	o5wT2PF7mY9mbFsk7GX0ESfAs4PhvlLFSdHcr0/0ak/71ezGxAobAw8TKvVBNXpD1UuwtlCfxgt
	IrFQ19xFoqStmjIDQh9n8uYU/hq4tcxj5APTtCotAXbMDcc1FNWB+Ybur0v/R7/TZEY0wHBsO/W
	EEtsjhGZPdOqX/e3bpq06AQvcLTVE+FUeMGtWqNXS+HEU6z1R5ku+3czBr+wxVaxl4ENabojSpk
	ZcRmKMc84trhwlznpIgtTCy2tyXc9Aug2iJOVjymU4jUhxYLPxSIzOjzVjpmCcEWGDtRvE
X-Received: by 2002:a05:620a:4449:b0:949:7bb1:ac5a with SMTP id af79cd13be357-9562c2ecd2amr3787595685a.16.1798492175157;
        Mon, 28 Dec 2026 13:09:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 245/423] libselinux: setexecfilecon(): compare the raw contexts
Date: Mon, 28 Dec 2026 16:03:16 -0500
Message-ID: <20261228210648.3758819-245-stephen.smalley.work@gmail.com>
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

If one request to mcstransd fails during setexecfilecon(), the
function can leave out the fallback type without an error: it returns
0 and the context for the program is that of the caller.  dpkg then
runs a maintainer script in dpkg_t and not in dpkg_script_t.

Whether the policy has a transition for the file is decided by
comparing the context of the caller with the computed one, and both
are translated, each by a request of its own.  A request that fails
gives the raw context back, so the same context can be s0-s2 in one
and SystemLow-Secret in the other, and they are no longer equal.

Use the raw functions for the four calls.  The contexts are only
compared and given back to the kernel, and mcstransd is no longer
asked.

Reference: ANT-2026-ERNGBI5S
Fixes: a2737333c795 ("libselinux: Refactor rpm_execcon() into a new setexecfilecon()")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/setexecfilecon.c        |  14 +-
 libselinux/tests/.gitignore            |   1 +
 libselinux/tests/Makefile              |   7 +
 libselinux/tests/test_setexecfilecon.c | 191 +++++++++++++++++++++++++
 4 files changed, 209 insertions(+), 4 deletions(-)
 create mode 100644 libselinux/tests/test_setexecfilecon.c

diff --git a/libselinux/src/setexecfilecon.c b/libselinux/src/setexecfilecon.c
index e0d6f3b7de4e..6b3550e5c94a 100644
--- a/libselinux/src/setexecfilecon.c
+++ b/libselinux/src/setexecfilecon.c
@@ -13,15 +13,21 @@ int setexecfilecon(const char *filename, const char *fallback_type)
 	if (is_selinux_enabled() < 1)
 		return 0;
 
-	rc = getcon(&mycon);
+	/*
+	 * Use raw contexts throughout: they are only compared with each
+	 * other and handed back to the kernel. Translated contexts are
+	 * not canonical, since each translation request may independently
+	 * fall back to the raw context.
+	 */
+	rc = getcon_raw(&mycon);
 	if (rc < 0)
 		goto out;
 
-	rc = getfilecon(filename, &fcon);
+	rc = getfilecon_raw(filename, &fcon);
 	if (rc < 0)
 		goto out;
 
-	rc = security_compute_create(
+	rc = security_compute_create_raw(
 		mycon, fcon, string_to_security_class("process"), &newcon);
 	if (rc < 0)
 		goto out;
@@ -40,7 +46,7 @@ int setexecfilecon(const char *filename, const char *fallback_type)
 			goto out;
 	}
 
-	rc = setexeccon(newcon);
+	rc = setexeccon_raw(newcon);
 out:
 
 	if (rc < 0 && security_getenforce() == 0)
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 700fa204d712..b13c90629f15 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -50,6 +50,7 @@ test-restorecon-digest
 /test-avc-open-setenforce
 /test-context-check-failure
 /test-restorecon-xattr-symlink
+/test-setexecfilecon
 /test-label-init-failure
 /test-compare-order
 /test-validate-lifetime
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 5a859fd19196..06cd9ca8a0c9 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -80,6 +80,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-avc-open-setenforce
 	./test-context-check-failure
 	./test-restorecon-xattr-symlink
+	./test-setexecfilecon
 	./test-label-init-failure
 	./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
@@ -88,6 +89,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-class-cache-flush
 
 clean:
+	rm -f test-setexecfilecon
 	rm -f test-restorecon-xattr-symlink
 	rm -f test-avc-open-setenforce
 	rm -f test-context-check-failure
@@ -283,6 +285,11 @@ test: test-avc-open-setenforce
 test-avc-open-setenforce: test_avc_open_setenforce.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_getenforce,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
+SETEXECFILECON_WRAPS = is_selinux_enabled security_getenforce string_to_security_class getcon getcon_raw getfilecon getfilecon_raw security_compute_create security_compute_create_raw setexeccon setexeccon_raw
+test: test-setexecfilecon
+test-setexecfilecon: test_setexecfilecon.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SETEXECFILECON_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+
 XATTR_WRAPS = getxattr fgetxattr removexattr fremovexattr statfs statfs64
 test: test-restorecon-xattr-symlink
 test-restorecon-xattr-symlink: test_restorecon_xattr_symlink.c ../src/libselinux.a
diff --git a/libselinux/tests/test_setexecfilecon.c b/libselinux/tests/test_setexecfilecon.c
new file mode 100644
index 000000000000..7f2d3b415d50
--- /dev/null
+++ b/libselinux/tests/test_setexecfilecon.c
@@ -0,0 +1,191 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <selinux/selinux.h>
+
+/*
+ * setexecfilecon() must reach the same exec context whether or not the
+ * context translation daemon answers, including when it answers only
+ * some of the requests made during one call.
+ *
+ * The kernel interfaces are replaced by the *_raw wrappers below. The
+ * translating variants are modelled on top of them in the way libselinux
+ * layers them, with a translation daemon that can be told to refuse one
+ * request, in which case the context is passed through unchanged.
+ */
+
+#define RAW_RANGE ":s0-s2"
+#define TRANS_RANGE ":SystemLow-Secret"
+#define CURRENT_CONTEXT "root:sysadm_r:dpkg_t" RAW_RANGE
+#define FALLBACK_CONTEXT "root:sysadm_r:dpkg_script_t" RAW_RANGE
+#define TRANSITION_CONTEXT "root:sysadm_r:hello_t" RAW_RANGE
+#define FILE_CONTEXT "system_u:object_r:dpkg_var_lib_t:s0"
+#define MAX_REQUESTS 8
+
+int __wrap_is_selinux_enabled(void);
+int __wrap_security_getenforce(void);
+security_class_t __wrap_string_to_security_class(const char *name);
+int __wrap_getcon_raw(char **con);
+int __wrap_getcon(char **con);
+int __wrap_getfilecon_raw(const char *path, char **con);
+int __wrap_getfilecon(const char *path, char **con);
+int __wrap_security_compute_create_raw(const char *scon, const char *tcon,
+				       security_class_t tclass, char **newcon);
+int __wrap_security_compute_create(const char *scon, const char *tcon,
+				   security_class_t tclass, char **newcon);
+int __wrap_setexeccon_raw(const char *con);
+int __wrap_setexeccon(const char *con);
+
+static int has_transition;
+static unsigned int request, refused, cases;
+static char exec_context[128];
+
+static int translate(const char *in, char **out, const char *from,
+		     const char *to)
+{
+	size_t len = strlen(in), from_len = strlen(from);
+
+	if (++request != refused && len > from_len &&
+	    !strcmp(in + len - from_len, from)) {
+		if (asprintf(out, "%.*s%s", (int)(len - from_len), in, to) < 0)
+			*out = NULL;
+	} else {
+		*out = strdup(in);
+	}
+	return *out ? 0 : -1;
+}
+
+int __wrap_is_selinux_enabled(void)
+{
+	return 1;
+}
+
+int __wrap_security_getenforce(void)
+{
+	return 1;
+}
+
+security_class_t __wrap_string_to_security_class(const char *name)
+{
+	assert(!strcmp(name, "process"));
+	return 2;
+}
+
+int __wrap_getcon_raw(char **con)
+{
+	*con = strdup(CURRENT_CONTEXT);
+	return *con ? 0 : -1;
+}
+
+int __wrap_getcon(char **con)
+{
+	char *raw;
+	int rc;
+
+	if (__wrap_getcon_raw(&raw) < 0)
+		return -1;
+	rc = translate(raw, con, RAW_RANGE, TRANS_RANGE);
+	free(raw);
+	return rc;
+}
+
+int __wrap_getfilecon_raw(const char *path, char **con)
+{
+	assert(!strcmp(path, "/postinst"));
+	*con = strdup(FILE_CONTEXT);
+	return *con ? (int)strlen(*con) + 1 : -1;
+}
+
+int __wrap_getfilecon(const char *path, char **con)
+{
+	char *raw;
+	int rc;
+
+	if (__wrap_getfilecon_raw(path, &raw) < 0)
+		return -1;
+	rc = translate(raw, con, RAW_RANGE, TRANS_RANGE);
+	free(raw);
+	return rc ? rc : (int)strlen(*con) + 1;
+}
+
+int __wrap_security_compute_create_raw(const char *scon, const char *tcon,
+				       security_class_t tclass, char **newcon)
+{
+	assert(tclass == 2);
+	/* The kernel only knows raw contexts. */
+	if (strcmp(scon, CURRENT_CONTEXT) || strcmp(tcon, FILE_CONTEXT)) {
+		errno = EINVAL;
+		return -1;
+	}
+	*newcon = strdup(has_transition ? TRANSITION_CONTEXT : CURRENT_CONTEXT);
+	return *newcon ? 0 : -1;
+}
+
+int __wrap_security_compute_create(const char *scon, const char *tcon,
+				   security_class_t tclass, char **newcon)
+{
+	char *rscon, *rtcon, *rnewcon;
+	int rc;
+
+	if (translate(scon, &rscon, TRANS_RANGE, RAW_RANGE) < 0)
+		return -1;
+	if (translate(tcon, &rtcon, TRANS_RANGE, RAW_RANGE) < 0) {
+		free(rscon);
+		return -1;
+	}
+	rc = __wrap_security_compute_create_raw(rscon, rtcon, tclass, &rnewcon);
+	free(rscon);
+	free(rtcon);
+	if (!rc) {
+		rc = translate(rnewcon, newcon, RAW_RANGE, TRANS_RANGE);
+		free(rnewcon);
+	}
+	return rc;
+}
+
+int __wrap_setexeccon_raw(const char *con)
+{
+	assert(strlen(con) < sizeof(exec_context));
+	strcpy(exec_context, con);
+	return 0;
+}
+
+int __wrap_setexeccon(const char *con)
+{
+	char *raw;
+	int rc;
+
+	if (translate(con, &raw, TRANS_RANGE, RAW_RANGE) < 0)
+		return -1;
+	rc = __wrap_setexeccon_raw(raw);
+	free(raw);
+	return rc;
+}
+
+static void run_cases(const char *expected)
+{
+	/* 0: every translation request is answered. */
+	for (refused = 0; refused <= MAX_REQUESTS; refused++) {
+		request = 0;
+		exec_context[0] = '\0';
+		assert(setexecfilecon("/postinst", "dpkg_script_t") == 0);
+		/* Each request made had its turn at being refused. */
+		assert(request < MAX_REQUESTS);
+		assert(!strcmp(exec_context, expected));
+		cases++;
+	}
+}
+
+int main(void)
+{
+	has_transition = 0;
+	run_cases(FALLBACK_CONTEXT);
+	has_transition = 1;
+	run_cases(TRANSITION_CONTEXT);
+
+	printf("PASS %u setexecfilecon cases\n", cases);
+	return 0;
+}
-- 
2.56.1

