Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492070;
	b=PPApyCTOIg3qYE28vBEFfQmMdnC49RCWfNB4NTKcRemQyj9sFdzUOhoJ2UvhyU7yrO4A
	 D4COwTCTYDLnahjsKdZrQlNDMMTwvpbPX9NUUxbExql+Z071fH/ZjNJDn9i1U2LmTd3Ib
	 XJGhQDLBS/pSQxpWQ3IPyouGIj4LQ21C0DzIIT/KGJIhl64zZ+9X7bsaww+CSxDfnpKyo
	 2FFoI4Bvl9xPxExGDIv4ev/cL4mlN78Pkw5HgwI+jTJerSbhyzxXyc9tJTxG07zkrNgWH
	 Gtr12UQ/GnLfKbc4hX4eNhQpBP7YWTbU4k+GWqrz1Wyf0yU9epmv10QmwyzPf2SYnvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N27BPrrJmAThlGlxTSxEsngcZp3duXS1p2L+7G/r+A4=;
	b=jR0xr/D96ozr3/Gq2orhas7vxGXpjslMfdylYbhry9z0Hzqv0UTyEdg9mXMV1gHoGx7c
	 ttezMeXIF7lf65Fi39CoZK1P5WcqAogooQKNBU1LBFkYm4InN4l2Fq47eGdTW+Jv8pEVQ
	 3az9AdoPrjrzIRJKTL9vtFE/L+DSMPv7Mo/tOwyQtXtyB/cNX/wbhbraZ8ugCgf/gNbHK
	 bSski+11md0h9RSdk1Mc2Uobexy492ZvAorge3+Q46NlTvaXRQcq/6X/X6/rD4toiHZ1Z
	 VP9MUe+Iba/FyPGWv1mOb0JlfQHJifN7ka5mUm/KccI9Jya29FwoNSvxXzPDJMA/xWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0zNwnd4;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E663E606A693
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E663E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0zNwnd4
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952c36154ceso565325785a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492069; x=1799096869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N27BPrrJmAThlGlxTSxEsngcZp3duXS1p2L+7G/r+A4=;
        b=W0zNwnd467tl1TGIZ/mNAK1+A2zBRobGqdfHAJc/80xUTN1iSe6c+h5iJ8y83ITOxf
         6Fydowwgw6HVKEoaQ8h60tBv2tTI4QNPmIHDDprgsh5LQxSKnLHXapuXEjesHQzaHWfq
         arH1pmghYtqay7m+hUu8XY2hxCowkK8R8G7wUaMo78FoGvRx3Lwo7nmWMYPTPgCaKnr6
         YURqzFU+ywfBGnyy6+PPxOxie4dytnbqlrw8VeWopnVh5D2EebwVPX2dcrLndplqwOTo
         Qw94Y9fqGNeWtDZUdKMEx93JMJP9dcvZT8lhaN3ni5v7QPhTXhmtGweJQy2f2vbP3tDJ
         HgcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492069; x=1799096869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N27BPrrJmAThlGlxTSxEsngcZp3duXS1p2L+7G/r+A4=;
        b=fBrB3hx2qiP0URvk0ZeHLL9Dyo6zKQGMe845Wpu6rSVCXYoqWJysQ9/g1CEPfAjZfp
         nGzU5rk6A9vdUS1QVWsthUhy5UIqrIP6r113M2WdYV1D7/MqMsGNrudSl3g8+tLwsBgU
         2BrdpMhdZ9ARk8HkSeWDzal71V+711xI8iU0OZ5HUUfTHtTpcdVcPGsBOa8BxDWLbe1z
         Pr9vUv8dqIFR5txCWsoa0CkFkuxFR7IPy2syu2cXjk5RpcNv0mTG35OqZ8gSIv7Ecdfb
         1R/oWfEOdtlHZKLRWl3UQkTSCvrpmavqbYzLdQJRNBShgcmuEttuhxDH/tvoC7NrqQk5
         SwJQ==
X-Gm-Message-State: AB4q+uFyn6pXGk6XQScvFwb12oPXrnendOXUkNH+fTuoe0SxqN6Tnic8
	ZldFBjrm8QKPV0TNpe/h3S5VniES4jxScpopBgU/dUV2/7Nm4umzaSfyaCYEuT9y
X-Gm-Gg: AZFdTZcbAJyHQ8KrHXEF5kDq9q1PQobjQIOk86kXbuzzjHnKihTj261Gc+I8CYkqX/D
	zTbGoZHQ3y2x8NZyfk5LKp3zL4QggSfeK/3vFsfBLSi3ObsO8Rr2GDYcc3Qx0aGKkYP9V0oj1l5
	zLSh7eAjaUe64sZ/eIIODNnKC/L/IX+61g2+oO3gQAGeTKk74RMpUAcraYfSi7PTk/N8RYz13es
	Mg1fsEVQta9r51nZM6aqhn0X7RY4D40714vwHHu/2tfQJBUGfrIQoBbBXqmmODbXSLTgJgFyP2f
	g/ZZ9WMsw8MhRjF52iof3tFNGw+SZGAMb7MEtWeBZZpNIZwtl+hlWx37d15r0lITm9hLvk9JE7W
	Nu+JeLil94kh76ccjuLtXokDFSAtyG+fE7MmD4vUuqsw7oyD/ve1SLMYbgREFbbbcqpywyddrFY
	Lu1c+52chq7M0dj+IiEGH7qEyGItocL58O3fkcQ9jr1VV7FURfG0lq/AGm/gK7xVMMyfqJWTYeu
	ZWBpqLX4zqXWlofggPeYrDwXSjLC3MCZOfWhFJI3/zsnmV8gjgYjfzxiauIu8CsDN5ZgJsObLOQ
	nzBnz+l9D4+yGInijjOp1ZNyNfHXb+RKx7qGty8Z36ElEqIs0zPVWsTMeYyzldWaxj//RSFKF3W
	P+Rp1eeJdq0Pu5XDf4b0jOPwWN7RYTUym7zk+1Y7K//9zhZiCIcsIhdZOHR6OKLurcXRLMz+gS9
	vi4nXke9NHWfExXjGu7IsZMKZpZ6uyMdjsNu3cmBMEQbt5vzihh9i4aIhBdiu++tQy1hQqIg==
X-Received: by 2002:a05:620a:468c:b0:952:7539:e426 with SMTP id af79cd13be357-9562c0030c2mr3893159185a.61.1798492068973;
        Mon, 28 Dec 2026 13:07:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 066/423] libsemanage: relabel the files of a store that is reached through a link
Date: Mon, 28 Dec 2026 16:00:17 -0500
Message-ID: <20261228210648.3758819-66-stephen.smalley.work@gmail.com>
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

semodule, semanage and setsebool -P no longer relabel the files that
they write where the policy store or /etc/selinux/<type> is reached
through a symbolic link, as with /var/lib/selinux a link to a
directory on another volume.  They say nothing of it and exit with
status 0; the files keep the labels that they were created with.

semanage_setfiles() calls selinux_restorecon(), mutes its messages and
ignores its result.  Since commit 67bc978bfaf9 selinux_restorecon()
does not follow a symbolic link in the directories of the path unless
it is called with SELINUX_RESTORECON_REALPATH, as setfiles and
restorecon call it, and fails with ELOOP.

Pass SELINUX_RESTORECON_REALPATH.  The files are then labeled as
restorecon labels them: by the path of the place where they are.
Before 3.11 they were labeled by the path that they were written
through, and the next relabel of the file system changed that.  A
store that is moved in this way needs a file context equivalence for
its place to keep the labels of the store, as it did before.

Reference: ANT-2026-2R4SDMTU
Fixes: 67bc978bfaf9 ("libselinux: restorecon: revisit pinning files to avoid TOCTOU issues")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |   8 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   6 +
 .../tests/regression/test_setfiles_link.c     | 141 ++++++++++++++++++
 4 files changed, 154 insertions(+), 2 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_setfiles_link.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index bc56bb847a9e..dc5a07da495d 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -3434,9 +3434,13 @@ void semanage_setfiles(semanage_handle_t *sh, const char *path)
 	selinux_set_callback(SELINUX_CB_LOG, cb);
 
 	/* Fix the user and role portions of the context, ignore errors
-	 * since this is not a critical operation */
+	 * since this is not a critical operation. A directory on the way to
+	 * the store or to the policy can be a symbolic link, which libselinux
+	 * follows only if it is asked to. The file is then labeled as
+	 * restorecon labels it, by the path of the place where it is. */
 	selinux_restorecon(path, SELINUX_RESTORECON_SET_SPECFILE_CTX |
-					 SELINUX_RESTORECON_IGNORE_NOENTRY);
+					 SELINUX_RESTORECON_IGNORE_NOENTRY |
+					 SELINUX_RESTORECON_REALPATH);
 	/* restore log_logging */
 	selinux_set_callback(SELINUX_CB_LOG, cb_orig);
 	/* Make sure "path" is owned by root */
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 911f6b63b4cd..c03568f587d9 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -16,5 +16,6 @@ test-genhomedircon-default-root
 /test-pending-user
 /test-ro-store-commit-num
 /test-port-legacy-range
+/test-setfiles-link
 /test-hll-filter
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index dc22b95819c4..cd4b159ec216 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -37,6 +37,7 @@ clean distclean:
 	rm -f test-port-legacy-range
 	rm -f test-hll-filter
 	rm -f test-ro-store-commit-num
+	rm -f test-setfiles-link
 	rm -f test-pending-user
 
 test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
@@ -58,6 +59,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-records
 	./test-ro-store-commit-num
 	./test-port-legacy-range
+	./test-setfiles-link
 	./test-hll-filter
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -126,6 +128,10 @@ test: test-port-legacy-range
 test-port-legacy-range: regression/test_port_legacy_range.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test: test-setfiles-link
+test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test: test-hll-filter
 test-hll-filter: regression/test_hll_filter.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_setfiles_link.c b/libsemanage/tests/regression/test_setfiles_link.c
new file mode 100644
index 000000000000..0e18e5b6f5b6
--- /dev/null
+++ b/libsemanage/tests/regression/test_setfiles_link.c
@@ -0,0 +1,141 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/xattr.h>
+#include <assert.h>
+#include <errno.h>
+#include <limits.h>
+#include <string.h>
+#include <stdlib.h>
+#include <stdio.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+#include "handle.h"
+#include "semanage_store.h"
+
+#define STORE_CONTEXT "system_u:object_r:semanage_store_t:s0"
+#define MOVED_CONTEXT "system_u:object_r:moved_store_t:s0"
+
+/*
+ * The xattr calls of libselinux end up in the functions below. Every
+ * file looks unlabeled, and instead of writing a label to a file the
+ * most recent one is remembered here along with the inode it was for.
+ */
+static ino_t labeled;
+static char label[sizeof(STORE_CONTEXT) + sizeof(MOVED_CONTEXT)];
+
+ssize_t getxattr(const char *path, const char *name, void *value, size_t size)
+{
+	(void)path;
+	(void)name;
+	(void)value;
+	(void)size;
+	errno = ENODATA;
+	return -1;
+}
+
+ssize_t lgetxattr(const char *path, const char *name, void *value, size_t size)
+{
+	return getxattr(path, name, value, size);
+}
+
+static int keep_label(const struct stat *sb, const void *context, size_t size)
+{
+	assert(size <= sizeof(label));
+	memcpy(label, context, size);
+	labeled = sb->st_ino;
+	return 0;
+}
+
+int setxattr(const char *path, const char *name, const void *context,
+	     size_t size, int flags)
+{
+	struct stat sb;
+
+	(void)name;
+	(void)flags;
+	assert(stat(path, &sb) == 0);
+	return keep_label(&sb, context, size);
+}
+
+int lsetxattr(const char *path, const char *name, const void *context,
+	      size_t size, int flags)
+{
+	struct stat sb;
+
+	(void)name;
+	(void)flags;
+	assert(lstat(path, &sb) == 0);
+	return keep_label(&sb, context, size);
+}
+
+/* The last label set was @context, and it was set on @path. */
+static void check_labeled(const char *path, const char *context)
+{
+	struct stat sb;
+
+	assert(lstat(path, &sb) == 0);
+	assert(labeled == sb.st_ino && !strcmp(label, context));
+	labeled = 0;
+}
+
+int main(void)
+{
+	char tmp[] = "/tmp/semanage-setfiles-link-XXXXXX";
+	char root[PATH_MAX];
+	char fc[PATH_MAX], store[PATH_MAX], moved[PATH_MAX], path[PATH_MAX];
+	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
+	struct selabel_handle *handle;
+	unsigned int setup = SELINUX_RESTORECON_IGNORE_MOUNTS |
+			     SELINUX_RESTORECON_IGNORE_NOENTRY;
+	semanage_handle_t sh = { 0 };
+	FILE *fp;
+
+	assert(mkdtemp(tmp) && realpath(tmp, root));
+	assert(snprintf(fc, sizeof(fc), "%s/file_contexts", root) > 0);
+	assert(snprintf(store, sizeof(store), "%s/store", root) > 0);
+	assert(snprintf(moved, sizeof(moved), "%s/moved", root) > 0);
+
+	/* The configured name of the store, and where it is moved to. */
+	fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)?\t%s\n", store, STORE_CONTEXT) > 0);
+	assert(fprintf(fp, "%s(/.*)?\t%s\n", moved, MOVED_CONTEXT) > 0);
+	assert(fclose(fp) == 0);
+	handle = selabel_open(SELABEL_CTX_FILE, &option, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+	/* First call: libselinux initializes with no mounts to exclude. */
+	assert(selinux_restorecon(store, setup) == 0);
+
+	/* Control: the store is a plain directory. */
+	assert(semanage_mkdir(&sh, store) == 0);
+	check_labeled(store, STORE_CONTEXT);
+	assert(snprintf(path, sizeof(path), "%s/active", store) > 0);
+	assert(semanage_mkdir(&sh, path) == 0);
+	check_labeled(path, STORE_CONTEXT);
+	assert(rmdir(path) == 0);
+
+	/*
+	 * Now the store is a symbolic link to where the directory went. Its
+	 * files are labeled, with the labels of the place where they are, as
+	 * restorecon labels them.
+	 */
+	assert(rename(store, moved) == 0);
+	assert(symlink("moved", store) == 0);
+	assert(semanage_mkdir(&sh, path) == 0);
+	check_labeled(path, MOVED_CONTEXT);
+	assert(snprintf(path, sizeof(path), "%s/active/commit_num", store) > 0);
+	assert(semanage_copy_file(&sh, fc, path, 0600, false) == 0);
+	check_labeled(path, MOVED_CONTEXT);
+
+	selinux_restorecon_set_sehandle(NULL);
+	assert(unlink(path) == 0 && unlink(fc) == 0 && unlink(store) == 0);
+	assert(snprintf(path, sizeof(path), "%s/active", moved) > 0);
+	assert(rmdir(path) == 0 && rmdir(moved) == 0 && rmdir(root) == 0);
+	printf("Relabeling in a policy store that is a link: passed.\n");
+	return 0;
+}
-- 
2.56.1

