Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365403;
	b=VM2CpM5j35o+VC+mkSIVhFrvaMjSXIhiFdYFAhZ7YknIQkALXl55mlelpJAe7NweDv4r
	 +p7biAL2RmlWK7rDwd+iHNvqkPf9KlBNYz2BlKIQWm84it0GzlToqolecWUsmH/zG1i8+
	 m7YhmUE5zW5rIqzRr3vmGtC+YeJAqlpnBLxDln6okKvv0v2dEQ5VSTTWukOPOpxvvXK9R
	 f4XWdC+EldOGrlzFnGRtsSJzM9k7gfC3lvpkk6Qlx8qbPaK9+YNfoswFWnDnTX3G4T9bW
	 kC/1/AGDZ0+zW5XxZVn40y/g7WY8/o0a7RNIWKBQvY6xEtfLVymSptybqGvHqhE3oGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LUmvtN3q/z7OZb6evYHLI31aUwiIkb9o7ZNexlt5wow=;
	b=tkJC4+vHlTGEFl6tNUwSt8HyXRw84lRKJVZGFVcrjr6+vi+iIulk56jl/nE4MkTni/zZ
	 xwgmot3f6Q4nve/hfADXJDysaTlfSjU+W283XaDqPbkTYoryLH4tQR5rm9/KdPvQy1kWl
	 0RbSKsx8+CTWghY4wiYCC8EBYFzHppJUnTKL7688NzscKDVtMVGe0NzRvun1B2T5ETONN
	 /+0jM+CBzxTaZRRIlRW93CWY9dUSa1JtoNLIibqdtn0iuoIgQWxuzKSQPZoX5JEfj0vMu
	 E4RSqbZNyGaZWh0gRnC4U57g0Nhf32wi7a67u+2PryuawB9Yx5uFszfHdwa4VUJX4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2IX2g8C;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA35606A326
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA35606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2IX2g8C
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d556c05dso17797226d6.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365402; x=1797970202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LUmvtN3q/z7OZb6evYHLI31aUwiIkb9o7ZNexlt5wow=;
        b=M2IX2g8CCuiImUVtkrYZzo24lAV81FFP64U4li/YE1VPPPj2afiTADXsOYfrdANFo2
         RbOdSi06B35fwUR5gkFOb3cYKQ4CoYgTw4D7XJnWD4yl+5AbK+Y5zhfVgeP2qtfWAa90
         kP7GiUSiAjNPXo88QYqAnvW9IPdfaW2xb0VL5HYIgR2qRLQgylMHO+UqwH4rqlA2mlgZ
         fih+SBZvatvCprQpHZJanE5tm7uPBk47kf29stBEWCOKk3xxgtkXOlghy7zj/k/IXOoU
         1sB47JvuWUtT+8BwxgRk+KfWVmoN/hXltiCDw9HrLovstp8pojf4qQbuuDH4BcIjXD3a
         OvWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365402; x=1797970202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LUmvtN3q/z7OZb6evYHLI31aUwiIkb9o7ZNexlt5wow=;
        b=ezFm1Uox/tMXoYlpgSUrwpRF937MSWivOwYYzI9zNGEfWJy1gdCD9zJQ+pN/6SLONT
         wh/nuqqBsRBlLnlbTdAlH4pFKOag21eKtuU4xYTeFDcrjpUCDwX/dE2VrIUm5uV+dm/s
         9rwYp5/bkQfMLBjEO/tvKoCTF6Q06hHor2ao5lnSvDC9PpfxZXsxxBmvpqYcaZtFCndM
         N2m5xMeRSSJzvAsvLPLV2A05M5L7Nay5oAqCALduzMd/P4BbRjIqKPZVj7GxVi6eXM9w
         hXvf0veHpffdh1na1vkTphUvJ08lu/m8ly/aCzyjD9fURdjxBMxVF82rLd9yRlU6q993
         I/TA==
X-Gm-Message-State: AB4q+uHn5jRTiTIH6PaNpC7O8q4T37xPxHRojqs0aaTvyGUN2Coj6amZ
	bSxUJ+rKlvdMO69ONF/txWFqJEtf74QlZe8Y33aJKBPURu9UasMLRmjHLL9gQPiJ
X-Gm-Gg: AZFdTZcx4VY4QkFvyITr23coWFxLX+5JpbVFtyrnNf1tsGtz/Hoo1hA/ywScPBHorn+
	lrfuaHI+wcQ+J15uzSv68s4SuZ1P/JVcDGPyP23qcN0Ibe10DCY2yuRKPvlWgDLHc2UZsG96RsI
	3NuigrfeoHRPy+PrgU2gbdOkdrtg1ozPg3DsA/WlWgN3hC7oNaV9YMqVEmm2xboM5Y7D9UDJ7Ci
	v+ZhGCl20b3gsEVn7SknKCO/yxE78Q6ZnOsbWEXs1Qasl1IVaZ/f9HpqueZ+hlE7ZrkMfciPhTV
	3i5MVDz54ImrzE/d2bkSd3jvIbYZRQ28FM2UPNtzFBH+2qxEwRViAbImWVkpxwYab/HsYmKAwR6
	F9ZhcRJOKOGhxis/afU5cExIwoF0XJLwjTr4pBYDFsD2yjla8u6sjcK+Ib57xjJb43MY/H83o13
	nHz9KMUTj6hMoahxb1MXvUJ+IKJYX4r45y3uHX51WLoLL5BSfjUESXQswNu5uF2yMxGC8oRQ3ei
	2QCNJw9ncOgkjoewetWOiYLvfBugNLYQmLN5RMNiuuRkFRzyqi03t8kkE5JcNiWvw4RoyC7/YA2
	htuu83eQ85il81PokxXf3ZCNAAWRU+kbS6WQBTPrtjZZ5gK6vdkP6Wc8D37iCIjvhEn7VFdyoK+
	ox5QVTWWup659KQFpnJ5jcgSscA3SqzayJ+EPFuAgiusnJtrwyotJdBwWUgjUfGqTEd0jyAedyl
	xxldqfgTnhpnFtf1zNuChIqxkCID4aPmqyIi7J4hBck3Z1ogEFIAco71Cp0xrgs6Dsm65U
X-Received: by 2002:a05:620a:44d2:b0:946:1dc:a276 with SMTP id af79cd13be357-94cad26528emr637096385a.18.1797365402449;
        Tue, 15 Dec 2026 12:10:02 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:02 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 14/42] libsemanage: release the read lock when a database fails to load
Date: Tue, 15 Dec 2026 15:09:09 -0500
Message-ID: <20261215200938.397364-14-stephen.smalley.work@gmail.com>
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

Outside a transaction, enter_ro() takes the store's read lock and the
dbase_*() query functions drop it again through exit_ro(). When loading
the database into its cache fails in between, enter_ro() returns an
error and its callers return without calling exit_ro(), so the lock
stays held. A later successful query on the same handle releases it,
but semanage_disconnect() and semanage_handle_destroy() do not: the
descriptor is dropped with the handle without being closed, and the
flock() lasts until the process exits.

A long-running client that survives one failed query, for example on a
ports.local record that does not parse, and then closes its handle
therefore blocks every other reader of the store, every commit, and
its own next handle, even after the file has been repaired.

Release the read lock in enter_ro() when caching fails, under the same
condition that acquired it. Leave the earlier failure paths unchanged:
they hold no lock, and on a handle that was never connected the
descriptor field is still zero rather than -1. Queries inside a
transaction do not take the read lock and are unaffected.

Add a standalone regression test that probes the lock file through a
second open file description after successful and failed queries, both
while the handle is connected and after it has been destroyed, and
that checks a failed query on an unconnected handle closes nothing. It
fails without this fix.

Fixes: dbbc21d20129 ("libsemanage: block on store lock by default")
Reference: ANT-2026-QJLPLEJR
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/database.c                    |   7 +-
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../tests/regression/test_read_lock_release.c | 151 ++++++++++++++++++
 4 files changed, 164 insertions(+), 2 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_read_lock_release.c

diff --git a/libsemanage/src/database.c b/libsemanage/src/database.c
index e50088b37f5e..74351dfb289a 100644
--- a/libsemanage/src/database.c
+++ b/libsemanage/src/database.c
@@ -32,10 +32,15 @@ static int enter_ro(semanage_handle_t *handle, dbase_config_t *dconfig)
 	}
 
 	if (dconfig->dtable->cache(handle, dconfig->dbase) < 0)
-		goto err;
+		goto err_unlock;
 
 	return STATUS_SUCCESS;
 
+err_unlock:
+	/* callers skip exit_ro() when entering the section fails */
+	if (!handle->is_in_transaction &&
+	    handle->conf->store_type == SEMANAGE_CON_DIRECT)
+		semanage_release_active_lock(handle);
 err:
 	ERR(handle, "could not enter read-only section");
 	return STATUS_ERR;
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 18c12ad053d2..af2b90c2729b 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -4,3 +4,4 @@ test-genhomedircon-parent
 /test-config-empty
 test-ro-store-policydb
 /test-ro-store-self
+test-read-lock-release
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 12842ecbaf80..2cb3abce9b6a 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -24,13 +24,15 @@ clean distclean:
 	rm -rf $(OBJECTS) $(POLICIES) $(EXECUTABLE) test-config-empty
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
+	rm -f test-read-lock-release
 
-test: all test-genhomedircon-parent test-ro-store-policydb
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
 	./test-ro-store-policydb
 	./test-ro-store-self
+	./test-read-lock-release
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -38,6 +40,9 @@ test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 test-ro-store-self: regression/test_ro_store_self.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-read-lock-release: regression/test_read_lock_release.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 PARENT_WRAPS = semanage_findval sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
 test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_read_lock_release.c b/libsemanage/tests/regression/test_read_lock_release.c
new file mode 100644
index 000000000000..38d1ea4fb567
--- /dev/null
+++ b/libsemanage/tests/regression/test_read_lock_release.c
@@ -0,0 +1,151 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <ftw.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/file.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+
+#define STORE "lab"
+#define STORE_DIR "/var/lib/selinux/" STORE
+#define READ_LOCK STORE_DIR "/semanage.read.LOCK"
+#define PORTS_LOCAL STORE_DIR "/active/ports.local"
+#define GOOD_PORT "portcon tcp 8080 system_u:object_r:http_port_t:s0\n"
+#define BAD_PORT "portcon tcp eighty system_u:object_r:http_port_t:s0\n"
+
+static char root[] = "/tmp/semanage-read-lock-XXXXXX";
+static char path[128];
+
+static void quiet(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	(void)arg;
+	(void)sh;
+	(void)fmt;
+}
+
+static const char *in_root(const char *name)
+{
+	int len = snprintf(path, sizeof(path), "%s%s", root, name);
+	assert(len > 0 && (size_t)len < sizeof(path));
+	return path;
+}
+
+static void write_file(const char *name, const char *text)
+{
+	FILE *fp = fopen(in_root(name), "w");
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static int remove_entry(const char *name, const struct stat *sb, int type,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)type;
+	(void)ftw;
+	return remove(name);
+}
+
+/*
+ * flock() locks belong to the open file description, so a second open of
+ * the lock file conflicts with a descriptor that the library left locked.
+ */
+static int read_lock_is_free(void)
+{
+	int fd = open(in_root(READ_LOCK), O_RDONLY | O_CLOEXEC);
+	assert(fd >= 0);
+	int rc = flock(fd, LOCK_EX | LOCK_NB);
+	assert(rc == 0 || errno == EWOULDBLOCK);
+	assert(close(fd) == 0);
+	return rc == 0;
+}
+
+static semanage_handle_t *create_handle(void)
+{
+	semanage_handle_t *sh =
+		semanage_handle_create_with_path(in_root("/semanage.conf"));
+	assert(sh);
+	semanage_msg_set_callback(sh, quiet, NULL);
+	semanage_select_store(sh, STORE, SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	return sh;
+}
+
+static semanage_handle_t *connect_handle(const char *ports)
+{
+	semanage_handle_t *sh = create_handle();
+	assert(semanage_connect(sh) == 0);
+	write_file(PORTS_LOCAL, ports);
+	return sh;
+}
+
+static void close_handle(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) == 0);
+	semanage_handle_destroy(sh);
+}
+
+static int count_ports(semanage_handle_t *sh)
+{
+	semanage_port_t **ports = NULL;
+	unsigned int count = 0;
+	if (semanage_port_list_local(sh, &ports, &count) < 0)
+		return -1;
+	for (unsigned int i = 0; i < count; i++)
+		semanage_port_free(ports[i]);
+	free(ports);
+	return count;
+}
+
+int main(void)
+{
+	semanage_handle_t *sh;
+	unsigned cases = 0;
+
+	assert(mkdtemp(root));
+	write_file("/semanage.conf", "");
+	semanage_set_root(root);
+
+	/* A handle that was never connected has no lock to release. */
+	int stdin_open = fcntl(STDIN_FILENO, F_GETFD) >= 0;
+	sh = create_handle();
+	assert(count_ports(sh) < 0);
+	assert((fcntl(STDIN_FILENO, F_GETFD) >= 0) == stdin_open);
+	semanage_handle_destroy(sh);
+	cases++;
+
+	/* A query that succeeds releases the read lock. */
+	sh = connect_handle(GOOD_PORT);
+	assert(count_ports(sh) == 1);
+	assert(read_lock_is_free());
+	close_handle(sh);
+	assert(read_lock_is_free());
+	cases++;
+
+	/* So does a query that fails to load its database. */
+	sh = connect_handle(BAD_PORT);
+	assert(count_ports(sh) < 0);
+	assert(read_lock_is_free());
+	assert(count_ports(sh) < 0);
+	assert(read_lock_is_free());
+	close_handle(sh);
+	assert(read_lock_is_free());
+	cases++;
+
+	/* The closed handle does not block the next reader of the store. */
+	sh = connect_handle(GOOD_PORT);
+	assert(count_ports(sh) == 1);
+	assert(read_lock_is_free());
+	close_handle(sh);
+	cases++;
+
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("Read lock release: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

