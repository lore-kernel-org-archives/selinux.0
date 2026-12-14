Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276835;
	b=OEgLnwz+wlrgU9hlVpWarOo7dycBad8/O3SAmUDyqsJaD48TcUaYfLFnC84FCT+dT7rT
	 Iwui05jXK6gecDhOshC54Rat5pZ34aohuZ5tyazdfiI9y1mfcM7bVMvU+iaSP/cb5/NSU
	 pfLnYinYp+9LmmkZpcJF8RemKgrp6XNJsIiKjohGNi9f32/c5Q+oI4WVZYz0EaOLjxI6D
	 VP14hdw2Sw1ZgEbeoFj0AITM2FyjIka9vnZSHU3QS8kVqUHx9rxjUlsGbc6BU66styEVI
	 9Vaz9oxzLNl2x8qpV36Fa4cpQdIbr3lggEAitLtj0OQ+VdLSnT9raFmDt8OYMY00rzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LUmvtN3q/z7OZb6evYHLI31aUwiIkb9o7ZNexlt5wow=;
	b=dTh2R251hPjDp+vc1FstlkX7gUM5P4ITFoUkozkkwoS6M1SP4eYcWFxAwtoxwhwxgsp8
	 Ddysi/aY4432Da4DJU21lLFv8mvxt3q8RDIYmSh0MdAiLARI4NfbwkTcG7aEv5Nnprj0A
	 1HcZteNwydIyNWcS4eDyFhY2thuDRdTPITksX3kdFjeEe6eCUrYQAHdsN9NmRsRRvlZqE
	 WxBl9Tmf9GsWlTLjNPZpW8/85a16ku0HHyMmIfqYbX3bJwFZa2XkTa4RatSzcYS5tVCry
	 TgOnwjOa7bDbTEiMwfdrnBGM9wIM2VBGohtfcc/08P4mYobTQ3/KA+jaPGk/hY3Aaow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo6tW322;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4F6606A327
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4F6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo6tW322
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e6cf94434so41595611cf.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276834; x=1797881634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LUmvtN3q/z7OZb6evYHLI31aUwiIkb9o7ZNexlt5wow=;
        b=yo6tW322XhrSxXQYkZDEpX75iZmKUjrcEYyfF7wmaut20McVfEsFoQgCLhJYB3YGp/
         sOHO/xv7UEjDok6J4xWstwIhxJjbzMJltEnJ6UNh6luBTOXcqy9ZbhqfGJXHE07MTz9j
         4wwBfpvYDcqHOrTuP3HgbTIJaDRpQV1lvM4SKRsRZ87rlDazJGWEMLjukc7cUKJ5PWdW
         A5Lcxlo64HK+1z8oAOmgGdF4oNB5w/19OSHxsIRZM+q1UWgrheVMCslfc3qt+jG6rCxM
         eyAgSbo69+pY0yfLmlnbAPcrGxq46Eg9hPQIwl/sOc6AbtDBsQu+UXUGicz/sGOEbwUC
         cbEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276834; x=1797881634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LUmvtN3q/z7OZb6evYHLI31aUwiIkb9o7ZNexlt5wow=;
        b=OdIgTOFWeCojXJ5fSMr29DBxtA//oMs7enckN54Kvlnv71BwHzBacgMn5FjqleimeD
         KMw5tUrLShwV1vkSbpJdXZldQF/jRRRsbktD8TtD3uc5yZYS7LPJJ5/Xiq0tW4rNlNut
         8D4S3C/XHC/5pNxKyp1dknlqremhfZPIYT9NuoJ9Qa2gnuZqINk3xGgshGdo+RJAdzux
         5JKUAzqI4o1y9ZRw7ttY3N4Yl7amrSkjkmaczEAiZhLLQICGH/HX0WeUtEaTGbevIZwm
         tbwEeuUeNPaAXbhodgSnDjY1QPHr7nYKxH+FIIefh0ksO4wz64x60KraGfqwGSQ27WZ+
         1IMQ==
X-Gm-Message-State: APuU4Z9Dfdv/JsFQPNWvxyYyTssGJPoWhbuT1YZXR4gmA2RLY1ygyKQj
	EtqwmEFAHY7TWIbV5XGN+580flwIsU3NwjbOCmvzgNkAWcjXG27Ovo5WuRjBVdoG
X-Gm-Gg: AZFdTZcuD1OcBq3AH3YaWWHxkqjxiVOnbAo/dVFrTsXJiCLifoBJizXrrJpzh7kgn2F
	CuJAaACR2W/dKQTFkKitg0hww6sgy8JG9C4hOXeVKEW/brh1aT3YsCcvCDQ7UoTicxPC1n4MYPI
	0tAQOxouFS40QF//Znpq/SZfwCJZrgjwaEgY6l8DhZTFaabiOwLp4aCDMc/CzjfCHe/LksqcKze
	OV3KJtGOXJI9vtree0jddB/Fu49RqGPZA62Baf4WsxvLV5zt8dNJtvXVfY2QZB35jyxRV2uNcAR
	vV85UFe5mqyPfXm72YYpbHasNKS1MdkNMzd0hnAsdP3Nqtgul6u4hNurLf+ElRp7YUCtsQtF+v9
	ktwFf8FacWfG01FE8QXz44+O041rJzbRPkvLdUglzZlJ4cRektt2bx2KadpeN8qIodvGjpqTW2c
	sfOGTWDDRPCCAn0IemnXb6nbc6fkKkAeBQv+lvi0UaTkEyAJ5UFso/z3USeLDRU9bS0IOj9+tqj
	TSwY+ci0mv00SK1kOC9fQcrjxaplfH4zb0+qObY4AkuK10Y1a2lf19S/zjZ1Z0iUZmaj5HeMM0O
	Lgz61sCMm+bAduurGncoz1LCGfFBrr7OPEFxVcuvCdBcTLfuwmXFOkG6VSWh3NDY9XfCV3ornRO
	lccvhERS4FF1wrTn8a0EN40qZkIlQI5ME+qIpmZX8PH+21RCHfRF0jG+5//phMhCWw82De4gyCc
	JotFYQv2yIhaCCbRD03MbJz6r1JK+B+qaG4zr7kvQh3z4wd7wa+Esk75Wsae6rphD40iLj
X-Received: by 2002:a05:622a:5919:b0:55d:3721:872c with SMTP id d75a77b69052e-55eab5e51dfmr144979831cf.72.1797276833686;
        Mon, 14 Dec 2026 11:33:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 06/33] libsemanage: release the read lock when a database fails to load
Date: Mon, 14 Dec 2026 14:32:25 -0500
Message-ID: <20261214193253.234257-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

