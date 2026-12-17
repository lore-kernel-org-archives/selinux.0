Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531718;
	b=jIjy6cbifN65zqQEc8SRBkGxXH1zH02Nzxs2rW5w8Sk9WzKeJFzMomvz90zSFIhIzbsl
	 cgSVRyzu9XW5Aj4moSD21h6Rvqe0uBC5ZFQbXLAjKNAiKBylYRaqfr+1vHqC9npTUka56
	 lJznWRc2Kw54Je12LqwPKe1Q9HTJDxowGYn5KtS1i66uMg5wAShDB0OWgwb4lYw1YMz34
	 Li3trvkQLcvAsExk6nuQNhzmC3i12Oo4mbXPq1OPc6crtTBcZFL5MQQU/hetMbriBV5nA
	 /mtkl6c1avsjfJh9j6a89Eimor5vsVCSfo4VBHoD72zQ9V82Ja4ejGtlojvZ891dt/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVuvzm363mF2z3PszWiLkmyNI8Tk963CdOv7hHcxPk4=;
	b=Irv/PfbYrfDn550Dr4g5nllgIBOUMhOUv9cLsyZJig9OLrWStytCycQsY1ueiqKoMPK8
	 883KdCd3hcs/kZO4dSci7bOl+KT7aa7fcYCF5vVRiSBG2Vcpj9keMPW2dLUSwAxIzp6tj
	 if4oSP5wHJIwPXjh39LLZGo23FvFJiGQWPmyakdKXpqRomxey7ii1iMgog1rSQZb/lIid
	 rQphS2i4YzBai8yIwH6uDYqoLv8K2JhhrS7WhzoMCsnm2a6IjM2qHlUALPNXERZq+anVh
	 7Pnj0DDVDV2hFKBSB1o1qZTITcdMhusbYs6tUK9pidyJCW0/nwZCoujTQpMnRwv2nlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTLu++zl;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F099606A33E
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F099606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTLu++zl
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so223160241.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531717; x=1798136517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVuvzm363mF2z3PszWiLkmyNI8Tk963CdOv7hHcxPk4=;
        b=tTLu++zlPnmTr6bweFsTP6xuliXwt6vpYzb4HH2B//HEzB4kxmoe0aAYih/Ng9WBsX
         V0uP/w7SWloeEnRHA9db91iQOQsy43e4y7621EmZIKRo1giRLdlugj+J8u4clbKbBF4e
         7h6qM20dnGGtimR9MVO146hLGje/eIJ/+jRJbyMd9YjIZGmaKYlMMvOn8XlNSgk024nH
         ZocS/dyo8vZFPHe5PRQdDjwQ4wUxmDZvGBi2SVl3QBgobX76idNcROkCyOURpNKw6UBD
         38i8V1NESDLbeTdChpLYNMNpEl9oXLwNXtWVntZdd59C4CPGXX6IF2+Yp+VFliUg7I0L
         BQhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531717; x=1798136517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVuvzm363mF2z3PszWiLkmyNI8Tk963CdOv7hHcxPk4=;
        b=FosPFveEfXhHpQXS2VGUXcp+ZNlekWlqMwICYQwEufnSafneDHZQwSRoQHTjRwWRlf
         AAfK1s4KiicGvZqyBg953BsNTsbGE2ERwnYGzxHcPK70sPhv13wvRDIdaQNV10RXDcnm
         wW2tEI5FcQSYTu+vWRmR6I2txgtMG/Zq0cg+Z0c02mwNCcUNW28zWSubRJ7ci+lS1UMc
         8zXoHu6gVI8hyLuaA1ZQe3W/I2OdqnYSZc3f3srJIthLrZGwIrertgZ4o/3wfcmZPDwo
         yVXak8mQ8V6x8inIXje6ZTdubjOyDRjGif0S/WVQ+IlOWznZjvE6T/rRC3vZQNImhEmN
         s8hg==
X-Gm-Message-State: AB4q+uEMv5fSTJJtVBnLcZHU0/Ygr62hhhcM1BnCXQqfBTm3VEs8dMHE
	gCbQzf2FKqzWPHvtAJLnWCniM7RMIMD7q0gY4N69lLiotAfjGdNJy8UIHHYaOhLS
X-Gm-Gg: AZFdTZdvWeoXmJhpyzQfRz78pL/EHFKmPXtV+xbi6yTc2RjLRrp4Bd4dT1Vqhrhiezc
	xXdgi8tPd3WmdsWzavU1oVTkE0iTMI1f1vesi9YDXdaDIcMDJVlcbcxuazY8JjJHYJsDmdtkcoX
	qDBE9l0a3ol4S1EQB4N8A9W2oIVBZCBTIoaidYXdVJJRnETU2NEM0rgp8D+Tj4SyRLTVGzLx7hy
	BWXS9J6z1Ei3O0UD5JF4e5MrR9YkFCErgS8b0sILGb0yEVEOVjCqq8KHwth8QIfIMqr4JczQFpa
	jyJ/dxCl1DoJ6Dg4gBumOWVH7haJ5Wl/kqAYrv90BuIdSjpdcc1O03Wr1hyxi1vRpy/Yr8s5pgS
	QvF5EVXyA4LaPokJU++zm0WFFNCe6G+YSbXWZEYy/5rQU9SkQXR+EvAIU3OpQLiCG2lut1f4W6k
	d16j9aFmcINjIPOIOuV5GjJSyRGl1+kAWi0sHZ79V5i4dbhR8RGawyZbt09U1pKLIaR8pYjIHdt
	HZlxGQSvbesHLh7CRRzsxk3Ei3wYFRGRfNP4EWshYQ/KoqkfhHe8VG0PdJuERSJbJqjlnQQGJpJ
	LX4RIQuuNaqYAIMnDXEI9r6MTl9GZFgcDD6GQLmPcU742cDxNqD+19Ww38hfNyQjOnwLA9GtI9z
	XM2F99wxshZQB3JNAN2Uq5BaxKM7V1WFNtXS1ofyZrLfVvz6IgikemB8Q+v7pIjaMpYgRkocLSZ
	fDaxWfUha5GWZumBCS0AdCpZuaUqe5PyFVqx3oPliWbAqpIAjujWLnjvuhgceNyg3OMoOH
X-Received: by 2002:a05:6122:1794:b0:5eb:2a6e:d3a7 with SMTP id 71dfb90a1353d-5f1bfb8bbe2mr1384573e0c.12.1797531717017;
        Thu, 17 Dec 2026 10:21:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm50219766d6.7.2026.12.17.10.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 4/6] libsemanage: let policydb databases find their file themselves
Date: Thu, 17 Dec 2026 13:21:34 -0500
Message-ID: <20261217182136.1937105-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
References: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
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

A policydb database is given two paths at semanage_connect(), for the active
store and the sandbox of a transaction. If neither exists, it goes on to the
read-only stores, but always to their policy.kern there. That is right for
all current databases, but not for one that reads another policy, such as
policy.linked.

Give it the file instead, and let it look up the paths when it reads the
policy. Add semanage_policydb_path(), which returns them in order of
precedence, so that other code can search the same ones.

No functional change intended.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/booleans_policydb.c   |  7 ++----
 libsemanage/src/database_policydb.c   | 31 ++++++++++++---------------
 libsemanage/src/database_policydb.h   |  5 +++--
 libsemanage/src/ibendports_policydb.c |  5 +----
 libsemanage/src/ibpkeys_policydb.c    |  7 ++----
 libsemanage/src/interfaces_policydb.c |  7 ++----
 libsemanage/src/nodes_policydb.c      |  7 ++----
 libsemanage/src/ports_policydb.c      |  7 ++----
 libsemanage/src/semanage_store.c      | 24 +++++++++++++++++++++
 libsemanage/src/semanage_store.h      |  3 +++
 libsemanage/src/users_base_policydb.c |  5 +----
 11 files changed, 56 insertions(+), 52 deletions(-)

diff --git a/libsemanage/src/booleans_policydb.c b/libsemanage/src/booleans_policydb.c
index d04cbd73b26a..525787a89b85 100644
--- a/libsemanage/src/booleans_policydb.c
+++ b/libsemanage/src/booleans_policydb.c
@@ -53,11 +53,8 @@ static const record_policydb_table_t SEMANAGE_BOOL_POLICYDB_RTABLE = {
 int bool_policydb_dbase_init(semanage_handle_t *handle, dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_BOOL_RTABLE, &SEMANAGE_BOOL_POLICYDB_RTABLE,
-		    &dconfig->dbase) < 0)
+		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_BOOL_RTABLE,
+		    &SEMANAGE_BOOL_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
 	dconfig->dtable = &SEMANAGE_POLICYDB_DTABLE;
diff --git a/libsemanage/src/database_policydb.c b/libsemanage/src/database_policydb.c
index 3f9b5426f14b..494d695e74ce 100644
--- a/libsemanage/src/database_policydb.c
+++ b/libsemanage/src/database_policydb.c
@@ -24,8 +24,8 @@ typedef struct dbase_policydb dbase_t;
 
 /* POLICYDB dbase */
 struct dbase_policydb {
-	/* Backing path for read-only[0] and transaction[1] */
-	const char *path[2];
+	/* Backing file in the store */
+	enum semanage_sandbox_defs file;
 
 	/* Base record table */
 	const record_table_t *rtable;
@@ -89,7 +89,7 @@ static int dbase_policydb_cache(semanage_handle_t *handle,
 	sepol_policydb_t *policydb = NULL;
 	sepol_policy_file_t *pf = NULL;
 	const char *fname = NULL;
-	unsigned int i, nroots;
+	unsigned int i;
 
 	/* Check if cache is needed */
 	if (dbase->attached)
@@ -105,17 +105,14 @@ static int dbase_policydb_cache(semanage_handle_t *handle,
 
 	/* Try opening file
 	 * ENOENT is not fatal - we just create an empty policydb */
-	nroots = semanage_ro_root_count();
-	fname = dbase->path[handle->is_in_transaction];
-	fp = fopen(fname, "rbe");
-	if (!fp && errno == ENOENT && nroots && handle->is_in_transaction) {
-		fname = dbase->path[0];
+	i = 0;
+	do {
+		fname = semanage_policydb_path(handle->is_in_transaction,
+					       dbase->file, i++);
+		if (!fname)
+			break;
 		fp = fopen(fname, "rbe");
-	}
-	for (i = 0; !fp && errno == ENOENT && i < nroots; i++) {
-		fname = semanage_ro_active_path(i, SEMANAGE_STORE_KERNEL);
-		fp = fopen(fname, "rbe");
-	}
+	} while (!fp && errno == ENOENT);
 	if (fp == NULL && errno != ENOENT) {
 		ERR(handle, "could not open %s for reading", fname);
 		goto err;
@@ -177,8 +174,9 @@ static int dbase_policydb_is_modified(dbase_policydb_t *dbase)
 	return dbase->modified;
 }
 
-int dbase_policydb_init(semanage_handle_t *handle, const char *path_ro,
-			const char *path_rw, const record_table_t *rtable,
+int dbase_policydb_init(semanage_handle_t *handle,
+			enum semanage_sandbox_defs file,
+			const record_table_t *rtable,
 			const record_policydb_table_t *rptable,
 			dbase_policydb_t **dbase)
 {
@@ -188,8 +186,7 @@ int dbase_policydb_init(semanage_handle_t *handle, const char *path_ro,
 	if (!tmp_dbase)
 		goto omem;
 
-	tmp_dbase->path[0] = path_ro;
-	tmp_dbase->path[1] = path_rw;
+	tmp_dbase->file = file;
 	tmp_dbase->rtable = rtable;
 	tmp_dbase->rptable = rptable;
 	tmp_dbase->policydb = NULL;
diff --git a/libsemanage/src/database_policydb.h b/libsemanage/src/database_policydb.h
index 90db4db2d7b5..cbeac3402823 100644
--- a/libsemanage/src/database_policydb.h
+++ b/libsemanage/src/database_policydb.h
@@ -25,6 +25,7 @@
 #include <sepol/policydb.h>
 #include "database.h"
 #include "handle.h"
+#include "semanage_store.h"
 
 struct dbase_policydb;
 typedef struct dbase_policydb dbase_policydb_t;
@@ -83,8 +84,8 @@ typedef struct record_policydb_table {
 } record_policydb_table_t;
 
 /* Initialize database */
-extern int dbase_policydb_init(semanage_handle_t *handle, const char *path_ro,
-			       const char *path_rw,
+extern int dbase_policydb_init(semanage_handle_t *handle,
+			       enum semanage_sandbox_defs file,
 			       const record_table_t *rtable,
 			       const record_policydb_table_t *rptable,
 			       dbase_policydb_t **dbase);
diff --git a/libsemanage/src/ibendports_policydb.c b/libsemanage/src/ibendports_policydb.c
index 4b3305ae3b00..dd0df5b18577 100644
--- a/libsemanage/src/ibendports_policydb.c
+++ b/libsemanage/src/ibendports_policydb.c
@@ -44,10 +44,7 @@ int ibendport_policydb_dbase_init(semanage_handle_t *handle,
 				  dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_IBENDPORT_RTABLE,
+		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_IBENDPORT_RTABLE,
 		    &SEMANAGE_IBENDPORT_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
diff --git a/libsemanage/src/ibpkeys_policydb.c b/libsemanage/src/ibpkeys_policydb.c
index 78bef9e07413..83cab8c02f1e 100644
--- a/libsemanage/src/ibpkeys_policydb.c
+++ b/libsemanage/src/ibpkeys_policydb.c
@@ -44,11 +44,8 @@ int ibpkey_policydb_dbase_init(semanage_handle_t *handle,
 			       dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_IBPKEY_RTABLE, &SEMANAGE_IBPKEY_POLICYDB_RTABLE,
-		    &dconfig->dbase) < 0)
+		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_IBPKEY_RTABLE,
+		    &SEMANAGE_IBPKEY_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
 	dconfig->dtable = &SEMANAGE_POLICYDB_DTABLE;
diff --git a/libsemanage/src/interfaces_policydb.c b/libsemanage/src/interfaces_policydb.c
index 1fb64cd9fe02..a7261138bcd1 100644
--- a/libsemanage/src/interfaces_policydb.c
+++ b/libsemanage/src/interfaces_policydb.c
@@ -50,11 +50,8 @@ int iface_policydb_dbase_init(semanage_handle_t *handle,
 			      dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_IFACE_RTABLE, &SEMANAGE_IFACE_POLICYDB_RTABLE,
-		    &dconfig->dbase) < 0)
+		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_IFACE_RTABLE,
+		    &SEMANAGE_IFACE_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
 	dconfig->dtable = &SEMANAGE_POLICYDB_DTABLE;
diff --git a/libsemanage/src/nodes_policydb.c b/libsemanage/src/nodes_policydb.c
index 910b6719d9ac..2db97806d81c 100644
--- a/libsemanage/src/nodes_policydb.c
+++ b/libsemanage/src/nodes_policydb.c
@@ -48,11 +48,8 @@ static const record_policydb_table_t SEMANAGE_NODE_POLICYDB_RTABLE = {
 int node_policydb_dbase_init(semanage_handle_t *handle, dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_NODE_RTABLE, &SEMANAGE_NODE_POLICYDB_RTABLE,
-		    &dconfig->dbase) < 0)
+		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_NODE_RTABLE,
+		    &SEMANAGE_NODE_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
 	dconfig->dtable = &SEMANAGE_POLICYDB_DTABLE;
diff --git a/libsemanage/src/ports_policydb.c b/libsemanage/src/ports_policydb.c
index e4106aafd017..dc3752353ec7 100644
--- a/libsemanage/src/ports_policydb.c
+++ b/libsemanage/src/ports_policydb.c
@@ -48,11 +48,8 @@ static const record_policydb_table_t SEMANAGE_PORT_POLICYDB_RTABLE = {
 int port_policydb_dbase_init(semanage_handle_t *handle, dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_PORT_RTABLE, &SEMANAGE_PORT_POLICYDB_RTABLE,
-		    &dconfig->dbase) < 0)
+		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_PORT_RTABLE,
+		    &SEMANAGE_PORT_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
 	dconfig->dtable = &SEMANAGE_POLICYDB_DTABLE;
diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index ec57a9a7d60f..8131918c738a 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -542,6 +542,30 @@ const char *semanage_ro_active_path(unsigned int idx,
 	return semanage_ro_active_paths[semanage_ro_order[idx]][file];
 }
 
+/*
+ * The @idx-th path (0-based) at which to look for a binary policy, in order
+ * of precedence: the sandbox in a transaction, ACTIVE, and ACTIVE in each
+ * read-only fallback root. Go on to the next one only if this one does not
+ * exist (ENOENT): any other error must not select the policy of another store.
+ * Returns NULL if there are no more.
+ */
+const char *semanage_policydb_path(int in_transaction,
+				   enum semanage_sandbox_defs file,
+				   unsigned int idx)
+{
+	if (in_transaction) {
+		if (idx == 0)
+			return semanage_path(SEMANAGE_TMP, file);
+		/* Without fallback roots the sandbox is complete. */
+		if (semanage_n_ro_roots == 0)
+			return NULL;
+		idx--;
+	}
+	if (idx == 0)
+		return semanage_path(SEMANAGE_ACTIVE, file);
+	return semanage_ro_active_path(idx - 1, file);
+}
+
 /*
  * First-existing of the writable ACTIVE path and each RO ACTIVE path,
  * for read-side lookups. TMP also falls back for local record files;
diff --git a/libsemanage/src/semanage_store.h b/libsemanage/src/semanage_store.h
index e5b94c72615f..33bf6a6cefab 100644
--- a/libsemanage/src/semanage_store.h
+++ b/libsemanage/src/semanage_store.h
@@ -104,6 +104,9 @@ extern const char *semanage_path(enum semanage_store_defs store,
 extern unsigned int semanage_ro_root_count(void);
 extern const char *semanage_ro_active_path(unsigned int idx,
 					   enum semanage_sandbox_defs file);
+extern const char *semanage_policydb_path(int in_transaction,
+					  enum semanage_sandbox_defs file,
+					  unsigned int idx);
 extern const char *semanage_path_read(enum semanage_store_defs store,
 				      enum semanage_sandbox_defs file);
 
diff --git a/libsemanage/src/users_base_policydb.c b/libsemanage/src/users_base_policydb.c
index 1cb90d3c1fb7..5a68de2e4e62 100644
--- a/libsemanage/src/users_base_policydb.c
+++ b/libsemanage/src/users_base_policydb.c
@@ -49,10 +49,7 @@ int user_base_policydb_dbase_init(semanage_handle_t *handle,
 				  dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_USER_BASE_RTABLE,
+		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_USER_BASE_RTABLE,
 		    &SEMANAGE_USER_BASE_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
-- 
2.56.1

