Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920792;
	b=BzOfI9n66GrRCGOshiF4KbuLytq5oUaVQv1xdvQbkgX0NRbbPvOJQHqqSkyNoQZp6m3j
	 4xbDkWl37/uA7/nQN4QLnvAZXmuLPGaGn5pMf0GmLxKxWzMXrez9GnNW3RL2skGq9EoV3
	 RHldx2EgqN95/czHgXtpcT+Tj0izRs875XW4yhec7dfDsnK3T9/0vby7IBSOTly77lC+K
	 Ja8KzhrGpFaihEh4V3KDQstwWfN9w6fVO0ErqBOp4cukJ39K5rW5pP5DWQd69YVdhkNDw
	 fT8ECVEUIn6clY/A3NnLd4nHwRHllC64HegUhNNlnbstGslDRuP8h8EkuvIQPLM+IhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zth7o6zACR1tGQV1jfB5ol0diBlErWNT8q5/CoyNKTI=;
	b=x09PzzViknWbAkm8nUaLrj3ouCf6MJpDCX3AY3OOuNnLB7BYetmeqNNZIgXtyK/Hy5R6
	 IQ3LRPqT+PunbzYr0/UwGkd/sXo7f3xgRyZoma+ddt9ktoEjW3J9dCZ6pLBLvwmcNqj+W
	 yQMUaitss1Q8shKj3euecr7kBMOQ2SrKyzZYtfNkvm8GEBm6F856BKCCALJ1vV5MFX5aq
	 iaLORrlg2q5lBhwykOUudSYBrJ72aHvHvI7q1WFGctIQEJ8wve5KMlUDJgiOIcrPly+5h
	 GTTPOD8bSooL3SjABNy5AgTa69UVri1rgUMMIfJMXuH3In/eNFYeqYcFvF7nTWuLcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrijXYBD;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F0E606A33A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F0E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrijXYBD
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e297d7a51so14847111cf.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920791; x=1797525591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zth7o6zACR1tGQV1jfB5ol0diBlErWNT8q5/CoyNKTI=;
        b=TrijXYBDNRLGZ7qLaaOS95NppDTR6b4Pbb/pgk2xOj+L1a8fzCTQsezNaVl2sQyCs+
         rAYsrG8tMW5Q9sIIu9HbNxc7fj8WJEDzdUWoH2lng/1GULpNKvv+EE0yaMjeeRyfVdPC
         g8o87I4tpgAyKhsKiG8/d1iRNPIQlEuMS/iPWFgWHy3qGK7/FqqTXbA+ZYSPnkDiMYjZ
         HgfgmtvxIEkZEz/Ln9WCBQ/w6vnirjHvp1Ei0nCa5WlqpuLpGnMWjElTQ+qAK27pISKJ
         zNCVyQDBfQg8J7Pt6cYvJ7MAnkHhJtbEmvOSUq9zd0/rY350AlOiH0DYgCxYTPAYu8Rf
         SFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920791; x=1797525591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zth7o6zACR1tGQV1jfB5ol0diBlErWNT8q5/CoyNKTI=;
        b=JIq/d7PlKIEXJEZrC26474Z4HqS58lng3AK8ZxS+kRD2Cfl1dG/DWADoMP0sfOu8lS
         OnuFHeM6DBwp3k1SqvIhME6G9tjZZj/zlGzBJ8KnMLL/WW9+ZY9nrTgt/yyBp3WcYa3w
         QBnDB41dEW6cwMFFcyTahqQR5znvXmmDhrevaceZYyaX3etm2RsC0KM4sLX6ivx/GKFQ
         Ye9D8AI8qhfpaopJbu1zk8x6ssfo4ek2/4776Wh5C4TKmboa4XhGjYIQ4TWRVEQnAB1t
         RWlALsMDKZpK3XdpeJdyohCU07jWygXjxXPr6KnXRYOPqdidQKTrSmthpTfiOMytqk9N
         +Krw==
X-Gm-Message-State: APuU4Z84vRJJV9deV8Jxp7Yl1ur7roIcSdED5L0aPgl9M/ZqOhk+6xe5
	jW5TSloPdyVKnXLUMiVZKWpNRgZ/n0F78+MieVNPCEJlrYZJFfGV3+AJaRI5VCB6
X-Gm-Gg: AZFdTZd0gneWn76TUpR1TXbS9wBaVMl3eCr7Pp3BnVqMly3s6MzXS11oDQT7xQIdH0S
	a1zGmpnl+mIHwWOSd+/qsaUr5mINmk4BZHlzEcV2Vh76+iw2dBZRbfiFC3mF/LvXBSsJKaT6bS/
	BjaqO8KRMFSMsYKOEgAPPZEmFq/pUUfPzn3w/FFH1kkwzz0kScyb90M+vUSbCWX29BBQqpfyCtU
	RCKk/h3rOuWYcowewbUrTQKPVSmUkqTJKa0UXCxqrMN6gZjde/HiHcOf5XAGkkimp2JPbRd0tBC
	uh+l8K6VtEOS4DzJakzZLV0MSkagurwnmAXXYMRp7u0/DQQ75sp2pDnVlos+wfMhQ83nDHb0xJu
	ca/HN63mg8AIu6y4+JPR2ZA/GnzR1e6FMXUucAxOg/oLHIcJiW+RDeB1CFIS5xGxJIy9eoL1oJO
	pFtAH/k6Bi1eLwNMAA/ozv6eRi6wUpbzSHW1sCjRuDDmfqbgm/oIHmhuGMLmrSqEUUIxA/o+mAD
	IvzmjtRP7sS5NdE35USj2apovefzO4V7eJrTKUsWqj8rmmMI2C3jFcalWDRRsikYYFtzaO/QpmM
	vV59/2L3h6HtW0p7TtT390PxQ93Ob56SpNbzJB4143SCWe1TB7d3lBjcrZEHuGO7ImxOZL1g8QX
	ebm3TRxRPWZQRa8ctjyyhU2Pk0hAo1Q9ux6okbjciQIr5FVqJom9BN6h9aB0XZ+0Zz3udrfWSK4
	gNDrqQpcWj3U+H/qV7JC1wXugMcnelEjzng5Z8tEbxsNmoI+KQ4Zn5VuIa6m1M0pg33g==
X-Received: by 2002:ac8:5d4d:0:b0:55d:3721:872c with SMTP id d75a77b69052e-55e9922466cmr2467431cf.72.1796920790833;
        Thu, 10 Dec 2026 08:39:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 28/35] libsemanage: recheck fallback identity when creating a store
Date: Thu, 10 Dec 2026 11:39:12 -0500
Message-ID: <20261210163920.26034-28-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

