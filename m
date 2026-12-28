Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492034;
	b=LaUovnQX+lwFYuVTIRRY2IqRDuR+4tvItm26XlXCcfubGScSK92TKDC1jm93pHRO3ij0
	 zoVx+Hgs1Aui6LoO2Z1MSuNv1C3D1W06VxY8lmduiUV8VfwGZvP2rBoT5FJX3vGu1SXXn
	 VgSL3+aOoMYF9TPhiTHpJXoTupce8nEV1GZH4qTh9uciWZDhlj4ww5/jcY8i3Z+56udtw
	 wLozX0VCU1udKyH6NgsQUDBtyhV/yy2rT0uePoQu3HpmdKqOe1Hf/JYIwlnzho1+WfWt0
	 /dudkXpNA63LiNx3kaC7kleh7hlzmgkmvjV4sfAy7MeUbVvLTCDbv1H+MduN97pkX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z16mQIqaH0DTEefGa+i7Ss/Obm0yAU458jDYTXzqXc0=;
	b=Bk7MHv6C/u4adPwjfSG4x5IkmD980+M8Girv7CD7aFpqieJYbFV8Oq0+q/mjgqfdX89X
	 u3XVeIup0QItJHRxlzzQZdOHrwowzP2cGXdN3gbh9uVHxVa/Zr3W7JA5KbKhDqjFTs+XP
	 ye9OthwYQj6wKuz1IcP2Lp+Z/QaZtu1tY2ERb6H87OnIDZ+7u+zabuctld6kVplZ7Hf+7
	 j+STgOsnLDqsqtPT88hkk9NYm7P+0XSTL61xMfZyDo6Dx+WAgTM3Io8xi5vqHtxK8VW4+
	 VHagQ7pXm5Pq38dmcFqlwBdvYBDoaka6fpRCbOUAHTvmM5HNZswaNA1Y4dPYUyT8Iww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnHZJElk;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A6C606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A6C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnHZJElk
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94f7bb4890dso930315985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492033; x=1799096833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z16mQIqaH0DTEefGa+i7Ss/Obm0yAU458jDYTXzqXc0=;
        b=hnHZJElkiAFy0E94r7cQze3JsMn1BKKA4Bt9n0T/AhYxbyoCw3iSk17s2YvqtJef9T
         Ttj0pzTrQ18mGD9fjUXBRfSIxoqN+RBxWpWpQaMC7g/eA60q5ihrOSydD35U7BIIqQcH
         gGN+cZEjvW1+W3aamWRM8tOpZmeOQlbSwkr94CjEBQi/6NnVgTirhIKfrLC4VvUPXvno
         vJVpXSsTv6eUeENd9/clvjM+//KLIfRC8nfpmZYDgufNxGPyqHYsWUANWw1wzJmJL45U
         EVpfn5ZtfBZlOLVNo5LsrLGP4Hpt/1KVW1oZ7bXMBL889Xt5gm2YSqZdBZfdo9eGqIJV
         8UrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492033; x=1799096833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z16mQIqaH0DTEefGa+i7Ss/Obm0yAU458jDYTXzqXc0=;
        b=Cm0Qq62uJnTP44GEMr3NSA2QT87Ns/othnjmxnRsJ6kbr2J8QtNtt8frQw5TrSNTyI
         biEI57t2+34J7Kdr5kQtBqYzFKfeclXLB4i6SGvFaW615HGCg74c2/SPP+PyjdFT9uRU
         VgASyn1jGp2/YhwabnK/y4jCIEDuYYeZDKEbCfD+vcyn3YiEqM0LEC7S9T0kFD8mYhry
         VU98H958sFKrck2LMjksOcSDYauTzs8x0I6P323CUr/tCgzdDisTMTjZWYssTiipiamp
         bgX91YYhGe1FLRE2G1HqnHCaaB+tM69gjzzd7mkPe4mt82/oiITepx5KaKtpTC4TeTfO
         LsRA==
X-Gm-Message-State: AB4q+uFWGXvH6FTnuYxGtI+dS7L/yXOVEWD+KbKXoAMsJUFqCwDvsaEb
	xFTU6dU46KI4YgSj9OpK+d2hBiIX1YQch7EpGII37YF1iRJ4ic18og/CrZD50bal
X-Gm-Gg: AZFdTZf5SvDUtv3vK6aNk1JN4LHu0Gh2/8oyWcPdG9mmSeOnLM1KfL8rIz25MAacB4w
	K5VM9FpsBkDB/atRatwWNAKZjRkeu0gG5OQldZtQJvov167sPhxhNkxugH5ufpVzvCiIY1NcsXo
	tUVwj2VmsK8XG5rPi8PQNfYV9NfwrHLdVVr3b3qV8jB1OeE0HK9JgHiQ4MlGblXws/5NXYZsuB7
	FfsMjSLG8skCphbDuYtVjcKupFvtlXmNVS9qjm48pyPdjlZaR3tyVpXg3i467m1Q+b/GGpJFARI
	7FBmF67/CYOl1YeivaaPvOeGyTgCTIC/51HN620CRqWOnzf1S8DnTD45lgRAoo2KHQNfkG4e1NP
	b1FTyNYouYBS6bn8HViAWV+V3jPpjVfFmWIaHj+Rp7QB9mZ3o0N6+Gt/OPF6sSvz82xkObbYAid
	4g0M9LmkG2VldRYCa1TYmLCGWBrfRfiPAr7WDQ1Kovu3JzA2cNUzk9KclRf3ey5per4NV9I9rTD
	cSK8HKOSOz7KkE7Bey2Tzoh+kwEJcMfB1JxU8EygoqeN0WzBYhRFHkCw4nSOZP9rVZDO8oWo0nw
	U2NEhczBKTAYl0ZZLD9s3Scvm+VMoRJSUvMlx2yu56kS2SrUQ1QpzRIwUuDz+R9VGuZE+ektpv3
	eh3gJY1pO52k37M5+FQ8dbxRA74C/oKCk9JvU+qEWi7P0G7NUCcSxVVJUAoW611YLJcnHgUW7HF
	EbgdCTvcbfFFOVz4eL3S4yvP02bEOkPNC+EcPgrejmviZPVx8OXG+hao3kSKlEHM/p6V48
X-Received: by 2002:a05:620a:a501:b0:94c:9b36:73f2 with SMTP id af79cd13be357-9562a7bde36mr2977159385a.16.1798492032729;
        Mon, 28 Dec 2026 13:07:12 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 005/423] libsemanage: genhomedircon: refuse a home root inside a labelled tree
Date: Mon, 28 Dec 2026 15:59:16 -0500
Message-ID: <20261228210648.3758819-5-stephen.smalley.work@gmail.com>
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

get_home_dirs() takes the parent directory of each home in the password
database for a home root, unless a file context of the policy matches
that directory, "so we don't label a non-homedir as a homedir".
fcontext_matches() cut the "(/.*)?" off the end of an expression before
the comparison, as it does with ".*", ".+" and "/".  What is left of
"/var/www(/.*)?" matches /var/www alone, although the entry labels the
whole tree: an account with its home in /var/www/m was refused with a
warning, one with its home in /var/www/html/m was not.  /var/www/html
then became a home root, and its generated entries, which come later
and so take precedence, gave the files two or more levels below it the
label of user home content after the next relabel.

The home directory field of an account can come from a directory
service, whose administrators need not be administrators of the host.

Leave "(/.*)?" in place: it then matches the directory and everything
below it.  ".*" and ".+" are still removed, so that home roots such as
/srv/home, below the "/srv/.*" of the reference policy, are accepted
as before.  A site whose home root is no longer accepted can name it
with HOME= in /etc/default/useradd or make it equivalent to /home in
file_contexts.subs; /export/home is accepted whenever it exists.

Reference: ANT-2026-OYOM74IP
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  6 +-
 libsemanage/tests/.gitignore                  |  1 +
 libsemanage/tests/Makefile                    |  7 +-
 .../regression/test_genhomedircon_conflict.c  | 88 +++++++++++++++++++
 4 files changed, 100 insertions(+), 2 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_conflict.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 5318a880cdc7..e65273611eb4 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -482,9 +482,13 @@ static int fcontext_matches(const semanage_fcontext_t *fcontext, void *varg)
 	} while (0)
 #define rstrip_oexpr(cstr) rstrip_oexpr_len(cstr, sizeof(cstr) - 1)
 
+	/*
+	 * "(/.*)?" stays: an entry that ends in it labels the directory
+	 * and all that is below it, so a directory anywhere in that tree
+	 * conflicts with it.
+	 */
 	rstrip_oexpr(".+");
 	rstrip_oexpr(".*");
-	rstrip_oexpr("(/.*)?");
 	rstrip_oexpr("/");
 
 #undef rstrip_oexpr_len
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 510d1240f29c..953ec7ed9a4b 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -11,3 +11,4 @@ test-read-lock-release
 test-genhomedircon-user-home
 test-genhomedircon-default-root
 /test-pending-user
+test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 5c2d2e67f7f4..fd305cd1d218 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -30,9 +30,10 @@ clean distclean:
 	rm -f test-stale-linked
 	rm -f test-genhomedircon-user-home
 	rm -f test-genhomedircon-default-root
+	rm -f test-genhomedircon-conflict
 	rm -f test-pending-user
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-conflict
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
@@ -44,6 +45,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-stale-linked
 	./test-genhomedircon-user-home
 	./test-genhomedircon-default-root
+	./test-genhomedircon-conflict
 	./test-pending-user
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
@@ -79,6 +81,9 @@ test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
 test-genhomedircon-user-home: regression/test_genhomedircon_user_home.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a -Wl,--wrap=getpwnam_r $(LDLIBS)
 
+test-genhomedircon-conflict: regression/test_genhomedircon_conflict.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a $(LDLIBS)
+
 DEFAULT_ROOT_WRAPS = semanage_findval sepol_context_check stat asprintf
 test-genhomedircon-default-root: regression/test_genhomedircon_default_root.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(DEFAULT_ROOT_WRAPS)) $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_genhomedircon_conflict.c b/libsemanage/tests/regression/test_genhomedircon_conflict.c
new file mode 100644
index 000000000000..ea9fb10dcf83
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_conflict.c
@@ -0,0 +1,88 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * Which directories does genhomedircon refuse as a home root because a
+ * file context of the policy covers them?
+ */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#ifndef GENERATOR_SOURCE
+#define GENERATOR_SOURCE "../../src/genhomedircon.c"
+#endif
+#include GENERATOR_SOURCE
+
+int main(void)
+{
+	const struct {
+		const char *expr;
+		int type;
+		const char *dir;
+		int conflict;
+	} cases[] = {
+		/* the tree that an entry labels, at any depth */
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/var/www", 1 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/var/www/", 1 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/var/www/html", 1 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/var/www/html/",
+		  1 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/var/www/html/a",
+		  1 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_DIR, "/var/www/html", 1 },
+		{ "/home/\\.snapshots(/.*)?", SEMANAGE_FCONTEXT_ALL,
+		  "/home/.snapshots/1", 1 },
+		/* but nothing next to it or above it */
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/var/wwwroot", 0 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/var", 0 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_ALL, "/srv/www", 0 },
+		{ "/home/\\.snapshots(/.*)?", SEMANAGE_FCONTEXT_ALL,
+		  "/home/corp", 0 },
+		/* entries for other kinds of files do not count */
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_REG, "/var/www", 0 },
+		{ "/var/www(/.*)?", SEMANAGE_FCONTEXT_LINK, "/var/www/html",
+		  0 },
+		/* a catch-all below a directory covers only that directory */
+		{ "/srv/.*", SEMANAGE_FCONTEXT_ALL, "/srv", 1 },
+		{ "/srv/.*", SEMANAGE_FCONTEXT_ALL, "/srv/home", 0 },
+		{ "/etc/.+", SEMANAGE_FCONTEXT_ALL, "/etc", 1 },
+		{ "/etc/.+", SEMANAGE_FCONTEXT_ALL, "/etc/app", 0 },
+		{ "/.*", SEMANAGE_FCONTEXT_ALL, "/srv", 0 },
+		{ "/usr/lib/", SEMANAGE_FCONTEXT_ALL, "/usr/lib", 1 },
+		{ "/usr/lib/", SEMANAGE_FCONTEXT_ALL, "/usr/lib/app", 0 },
+		/* an entry is a regular expression */
+		{ "/mnt(/[^/]*)?", SEMANAGE_FCONTEXT_ALL, "/mnt/nfs", 1 },
+		{ "/mnt(/[^/]*)?", SEMANAGE_FCONTEXT_ALL, "/mnt/nfs/home", 0 },
+		{ "/opt/[^/]+/data(/.*)?", SEMANAGE_FCONTEXT_ALL,
+		  "/opt/app/data/users", 1 },
+		{ "/opt/[^/]+/data(/.*)?", SEMANAGE_FCONTEXT_ALL,
+		  "/opt/app/users", 0 },
+	};
+	semanage_handle_t sh = { 0 };
+	unsigned i;
+
+	sh.sepolh = sepol_handle_create();
+	assert(sh.sepolh);
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		fc_match_handle_t hand = { .dir = cases[i].dir, .matched = 0 };
+		semanage_fcontext_t *fcontext = NULL;
+
+		assert(semanage_fcontext_create(&sh, &fcontext) == 0);
+		assert(semanage_fcontext_set_expr(&sh, fcontext,
+						  cases[i].expr) == 0);
+		semanage_fcontext_set_type(fcontext, cases[i].type);
+		assert(fcontext_matches(fcontext, &hand) == 0);
+		if (hand.matched != cases[i].conflict) {
+			fprintf(stderr, "%s against %s: %d, expected %d\n",
+				cases[i].dir, cases[i].expr, hand.matched,
+				cases[i].conflict);
+			return 1;
+		}
+		semanage_fcontext_free(fcontext);
+	}
+
+	sepol_handle_destroy(sh.sepolh);
+	printf("genhomedircon conflict: %u cases passed\n", i);
+	return 0;
+}
-- 
2.56.1

