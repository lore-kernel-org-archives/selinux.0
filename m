Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933608;
	b=X8EpBg6bwdZKKRadwyD3Xh92UsNn8rPkXec5VK195dJ0KEZk6KNcf/xUq9W7hX1ypqSf
	 ZPLqdOiOSgTzN0TtglRFLxXArO/Jdu43sy/F0A8oYAaMOeWorsL+9ItAhpDusFcSBT6m3
	 KGYIMpmdriGTe6K4dNgMyFbwyCEVV5LNr5bpjsVvLkVWiDsf7gkJxfMO8X0kKJ5iuScMS
	 Vv5kvjjEha3+GoesKqW6AxKBFa8ccW8WHjbIXXKjjlORk46u8CPj2fZFXH6ifV4wb0ZsG
	 5ivkT5AHTaTPKLEeWetP8WSddVNeT/Q6JFH/OZczDGM01zLNb9UbzBIsxVbIMAZyavA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpUrPeo8mz9fTEyn2+jUgWPXoSQg3EXWXbFVMISTy8c=;
	b=Gz58Pd5wWoHFGF5moa+b//AsWFy8BYe0DrEBzWYEBS2r1TSy+ccwxK/FO3yqyLiiJlsR
	 DRLd7eFMTZHT0RqwTZfIuPgJeizIg2DNJ6HT9UL0rc7Piw+LHjnt/+NZykaamMPOvnOUC
	 I1WUODC0wnUy3Nn3sX/Ee5urHX7NR0m+IRs3cwfzEfGBdS+MS88mWupwQ41v+zHDNTX58
	 +DvMou3NvxSYL5BrylriXERrcWHeKFeks6+YIE92qGuemOw4fZwrQXRBdrRyUwfAa9LaS
	 0HZR2yo6hHqjVsczT/fuFbuJYWhaKV9ttup7OWKR7VE9LsVrlY69a0JL18Vr2KEHz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXaE8I4s;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82898606A331
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82898606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXaE8I4s
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55c48582654so1304031cf.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933607; x=1797538407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpUrPeo8mz9fTEyn2+jUgWPXoSQg3EXWXbFVMISTy8c=;
        b=WXaE8I4sy2PLq3K6MQCnyKDbJJxNYEBPOSyUfLaETFCxrlg0pJw7InGsTAt/znmPlA
         hjDYe/UMYPZf1+XFQXknZxW6tksRElPMcturtlsvowGiSwjLkR7d46RxiilIqfhP+uTT
         caL3xMBpVzaHWDgBA011oXycJvt14MHR3ew49japX9qdHLeUI2zH542foghcuPiRcUcG
         4g2jM/GZe/1CdMJyS3AeMDNitr9yBhu1xXKY3lHcgY/X9egitDgipRGAO8MLh6PsZTEY
         eSM59EEwz3TzB1VWyMgjCaAhEQx3kqYb6MT15too8lEhGhljrmviOPw0wM8OHoA2psXQ
         toiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933607; x=1797538407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpUrPeo8mz9fTEyn2+jUgWPXoSQg3EXWXbFVMISTy8c=;
        b=kj1VpYnOFZsAEnDOhlV0GDvyCrxR1IJSXI/uQ8Cc/dQVx8MfE9FX1Pj0crGHHIRM+2
         Q08AJ1z7+WqVE6Se5ZrO7sFlTx1atpPrc2fQ+UEh3oa6XlUD6nQXMr1CranuDJ73Thy0
         uMvhcvgVyOMarOqlP5nVU0jOWWCnvBXcB5dUJas40KNDOledUxGmpcuufZndqZUskEMR
         +vg0l3tsnGo+RJ3zSuhjcKh7aGEjgocpVQiEQAdXKbmDdg0tACK+B+EJOfRXvmeQ6LkM
         x/SuHw21cBZmbQch3FWNg5Q/j0pR9YzGDBFZywZpVnzFSaU1XnjQN1RNZhZprvKLIIIw
         2q6A==
X-Gm-Message-State: APuU4Z+DuMhB2l7rRQdQdlFGxi+jXVTtRroei0cTlihq5Bh7sMgrYQpx
	uQsfgVhbGU8YOlSqaU8d39GBKocGYChs7lrHWQe5/vCjDxlsjqbjW1knL0uIuu56
X-Gm-Gg: AZFdTZdP6Wn7d0X2oQskV13Tc2ss4nBXCOyF2Pp/yy6Jl9D0lnL9nTyjuGG1sIMrbsx
	m+VscmHQWYQqgRtw+cXOfs2NbqyHx51ZHr8YxgrzBlv/UZn8NE6+weRZY4Bhg+NuEUKRWOSuYzI
	84bPfVIrKsTyoJASBqUDKjEQZz4PfH4sE0TGaYrpHSKajymaV+BqsGdz+JelLnsjk35RPSfttmm
	FLtNuPJW4VEVyK7tmZj9xFngB2aeMstL6zMcYNPn2HzZyq97HGq1p78ACbat5yjkkcd6ECAdoW0
	nPZJY4+K+z4pmZtTYT4BsaNGK33UZlKTgsX9T35rSiSYw/ntAkwnJAH5LvShZ0anr7SgXtwkej6
	Dt+SHW4bbO93Jbs7iJjdMLb2Z8cV1Dpzn7Y+2ksGy4+TRQQtHg4Ern5icAl9EAirYiX6O4UWyTH
	MivN9wzArvesB3fi7rwSDonSII7RpgNpvn79AZ94CRP9JYpdJ6Dhnk0EFMkDrjTx9UmpmATZQgl
	eqXB6RmQ1rVIukDE8UMes0mlxTzFYWbARzRaGFq09FsLh3LPT1Y8HBt2V9v3ijrKOODSWWRAAnX
	u9R0Z5lnRxYPi8EamnptbOUH9TptV8rL3vuYTUH9exzRW9qMtzI6J+ZDFtLrQtTBjcS0y0noYvY
	DVnh8QfuRufXWVAuCcqo1ya1UqFrWPjmDpbiE1JwRueX/owbfL/7PN1AG9av4J50m9LE0QAHklY
	k0752tdKVQR04bYvBYveCoeewgUk8rgEXrGoobkm11EP9LhQ==
X-Received: by 2002:ac8:5d04:0:b0:55d:776d:c774 with SMTP id d75a77b69052e-55e991d4154mr12373711cf.31.1796933607354;
        Thu, 10 Dec 2026 12:13:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 8/9] libsemanage: recheck fallback identity when creating a store
Date: Thu, 10 Dec 2026 15:13:07 -0500
Message-ID: <20261210201308.28330-8-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
References: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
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

When the writable store cannot be identified at initialization, compare
active directories once the writable skeleton exists. Preserve the order
of distinct fallback layers and keep previously returned path strings
valid for connected databases.

Reference: ANT-2026-L31PZ5MG
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c | 64 ++++++++++++++++++++++++++------
 1 file changed, 53 insertions(+), 11 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index bc7179a8f0df..ec57a9a7d60f 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -77,8 +77,10 @@ enum semanage_file_defs {
 static char *semanage_paths[SEMANAGE_NUM_STORES][SEMANAGE_STORE_NUM_PATHS];
 static char *semanage_files[SEMANAGE_NUM_FILES] = { NULL };
 
-static char **semanage_ro_active_paths;
+static char *(*semanage_ro_active_paths)[SEMANAGE_STORE_NUM_PATHS];
+static unsigned int *semanage_ro_order;
 static unsigned int semanage_n_ro_roots;
+static bool recheck_ro_roots;
 static int semanage_paths_initialized = 0;
 
 /* These are paths relative to the bottom of the module store */
@@ -215,16 +217,19 @@ static int semanage_init_ro_store_paths(semanage_handle_t *sh)
 	if (n == 0)
 		return 0;
 
-	semanage_ro_active_paths = calloc((size_t)n * SEMANAGE_STORE_NUM_PATHS,
-					  sizeof(*semanage_ro_active_paths));
+	semanage_ro_active_paths = calloc(n, sizeof(*semanage_ro_active_paths));
 	if (!semanage_ro_active_paths)
 		return -1;
+	semanage_ro_order = calloc(n, sizeof(*semanage_ro_order));
+	if (!semanage_ro_order)
+		goto err;
+	recheck_ro_roots = stat(semanage_files[SEMANAGE_ROOT], &store_sb) < 0;
 
 	for (i = 0; i < n; i++) {
 		if (asprintf(&store, "%s%s/%s", semanage_root(),
 			     sh->conf->ro_store_root_paths[i],
 			     sh->conf->store_path) < 0)
-			return -1;
+			goto err;
 
 		/*
 		 * The writable store is not a fallback for itself, e.g. when
@@ -235,8 +240,7 @@ static int semanage_init_ro_store_paths(semanage_handle_t *sh)
 		 * directory (trailing slash, symlink), by identity.
 		 */
 		if (strcmp(store, semanage_files[SEMANAGE_ROOT]) == 0 ||
-		    (stat(store, &sb) == 0 &&
-		     stat(semanage_files[SEMANAGE_ROOT], &store_sb) == 0 &&
+		    (!recheck_ro_roots && stat(store, &sb) == 0 &&
 		     sb.st_dev == store_sb.st_dev &&
 		     sb.st_ino == store_sb.st_ino)) {
 			free(store);
@@ -244,20 +248,31 @@ static int semanage_init_ro_store_paths(semanage_handle_t *sh)
 		}
 
 		for (j = 0; j < SEMANAGE_STORE_NUM_PATHS; j++) {
-			if (asprintf(&semanage_ro_active_paths
-					     [k * SEMANAGE_STORE_NUM_PATHS + j],
-				     "%s%s%s", store,
+			char *path;
+			if (asprintf(&path, "%s%s%s", store,
 				     semanage_store_paths[SEMANAGE_ACTIVE],
 				     semanage_sandbox_paths[j]) < 0) {
 				free(store);
-				return -1;
+				goto err;
 			}
+			semanage_ro_active_paths[k][j] = path;
 		}
 		free(store);
+		semanage_ro_order[k] = k;
 		k++;
 	}
 	semanage_n_ro_roots = k;
 	return 0;
+
+err:
+	for (i = 0; i < n; i++)
+		for (j = 0; j < SEMANAGE_STORE_NUM_PATHS; j++)
+			free(semanage_ro_active_paths[i][j]);
+	free(semanage_ro_active_paths);
+	semanage_ro_active_paths = NULL;
+	free(semanage_ro_order);
+	semanage_ro_order = NULL;
+	return -1;
 }
 
 static int semanage_init_final(semanage_handle_t *sh, const char *prefix)
@@ -524,7 +539,7 @@ const char *semanage_ro_active_path(unsigned int idx,
 {
 	if (idx >= semanage_n_ro_roots)
 		return NULL;
-	return semanage_ro_active_paths[idx * SEMANAGE_STORE_NUM_PATHS + file];
+	return semanage_ro_active_paths[semanage_ro_order[idx]][file];
 }
 
 /*
@@ -688,6 +703,25 @@ static int mkdir_recursive(const char *path, mode_t mode)
 
 /**************** functions that create module store ***************/
 
+/* Connected databases can retain path pointers. Filter the search order,
+ * not the backing strings, once the writable tree has an identity. */
+static void filter_ro_active_paths(const struct stat *active)
+{
+	unsigned int i, k = 0;
+	struct stat sb;
+
+	for (i = 0; i < semanage_n_ro_roots; i++) {
+		const char *path =
+			semanage_ro_active_path(i, SEMANAGE_TOPLEVEL);
+		if (stat(path, &sb) == 0 && sb.st_dev == active->st_dev &&
+		    sb.st_ino == active->st_ino)
+			continue;
+		semanage_ro_order[k++] = semanage_ro_order[i];
+	}
+	semanage_n_ro_roots = k;
+	recheck_ro_roots = false;
+}
+
 /* Check that the semanage store exists.  If 'create' is non-zero then
  * create the directories.  Returns 0 if module store exists (either
  * already or just created), -1 if does not exist or could not be
@@ -760,6 +794,14 @@ int semanage_create_store(semanage_handle_t *sh, int create)
 			return -1;
 		}
 	}
+	if (recheck_ro_roots) {
+		if (stat(path, &sb) < 0) {
+			ERR(sh, "Could not stat active module store at %s.",
+			    path);
+			return -1;
+		}
+		filter_ro_active_paths(&sb);
+	}
 	path = semanage_path(SEMANAGE_ACTIVE, SEMANAGE_MODULES);
 	if (stat(path, &sb) == -1) {
 		if (errno == ENOENT && create) {
-- 
2.56.1

