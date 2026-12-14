Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276841;
	b=hI7CxXEMxu9N7FFWtqXGo/3q1+TeNPAsFk4AAtP1wb8/bDHa24DytFnhTibyGzIG6h9c
	 AxUPeL62HSm+ocTdGtGxUMvNdaAnE0qTP+FlfFgnf4BngZfYmbjpnf3lCU78NdvTkWo+4
	 zeYhr8ILfGuQCPa4aFP0lZQYb/9zWEXV1CKsMhimiW7TfEBpe0Ldb88s3wIw8tZJXMM7E
	 wZ+nanGDlIlBsG2UB8M4f0yB5C8MdUH7aOhnnMIxAmBIWQUPkPX8Wev/iAdsm9BVR1YUn
	 EGxbEX+km0DsMmN2FeMGcd4iNGbp+s+EUIAIAWd3EqgfICHiFpje7ZsrQ12iBen98tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rQVxPZpxeINxqBJEpgLhgf/9AYpWkIkz9QN9WWRqNUI=;
	b=bM5/Mo4/jBOrnX42f52Gj9mbYbX5VQrpzUx5CIBTbZxZembn2/ICCpY/oklGVCN+tdZJ
	 Yh9b6zmW4HLabqBKbXLbYElLGxuxky0A1mMAizXliZ1O1cyeyUcC9RtDuGf/mDSCkUPBl
	 lMVSgntrNnbn5UqZUqLhO3ddTMlXyQTqT27qnwGRkStyeRyjbileTHVtac/hYTmjefulG
	 xoCQMsKqaegtSMp4a9szOuhzBWkjJUdGestEHosUUdtjGewcaT65hrur3zEBwn5tTEHra
	 x0K6Itmm8a/ceMUNGKbfCwZxxKf5Eh9IDiDlPTpD1x3eA/DL9+LUFVdF6xMyQZ/7T3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S94uVczW;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC1A606A324
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC1A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S94uVczW
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55f5dd35dd8so17052931cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276839; x=1797881639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQVxPZpxeINxqBJEpgLhgf/9AYpWkIkz9QN9WWRqNUI=;
        b=S94uVczWcD9gzLPQ6iN7Mb5Bxdi/Sf7xLGnwyDun5AmmNR7azv2D3EmIk9w4JuSud0
         X26ZEMZ5rkeCqaLgfVl0b2afKzaQVRa3iXStPbKRVg2TX0HvNJgjx++Z22FVeDmLSYtP
         gQ/cVe7E/tUZN34/jhZYU52yKJfsSsmo1S6qVKCVDFQ7ezxek4HAHVfdtX7lPpqGQt9l
         KcPugaTephwmVkOcS0MGggl0NkCNR99IjZZwfF8RaAs6Hm5r3vl96odP6ZtGxXoORlUg
         uU+WyEerXkO9yyVpdwgtZWsM0OrqBnyXfTh6fyq6nEwmtrBRNOXp4T/E8YUP6U8EQ5n7
         7rSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276839; x=1797881639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQVxPZpxeINxqBJEpgLhgf/9AYpWkIkz9QN9WWRqNUI=;
        b=ifTF1gRPDL6rKhk7hUPww0LCruITQI1zYeUTwmK32T+sagEuwia9oopsG8+qmz2x80
         Hh3cPXfpCNhHTqyaNvVw4JwKJy0joWsiDQaJiMbbntl0qG3df6PmIyX6z+m1YCP/9not
         zXAViB0hihufkjV0Q2wNwsQP9sf0ppS7M32eG7utkC2HNAqcUIY8rbcw/WothDATutHa
         VU9ta+7BspghlK5IhLB1YonPxTHSALR36tZ2Ow5ktYnGZrZt7K63opBIdMF+7lPKKyUc
         VMRWX5OlY4nyjBZsYOgfAotiqK65srXrugR7j1VEQJwjNLk5tPYQCWfrj/IGkLJ8cpLO
         iT+w==
X-Gm-Message-State: APuU4Z9ZgqfVesGTpZJivGuqEEm5iVmPaiLYU8ngjtRe+iJmTIkOa3NW
	Ct3mnbcnJw4mYHtoCsd0BAjKMYyLs1g8VjoW8tDMPT7rR4COXSDcJvsKbU01APyK
X-Gm-Gg: AZFdTZceOGR2QRyO81LF2FJEx2xR/z3AkNZszs57P9aWaSShMdPNTLsQpeImFlJAv7q
	s663fjiB4sE+lizd+WSuVqfk3+no7ixw1gj5dtfNvDCC6GEQjNLBUzhdm1oNtZGYoythxZONesS
	YSIY33eCiHBLT1TyWrrnmW8ob1IDA+y1bR/W/gi5lccuDWEY/9zfx9ROi7RBNI2U4Kcw+l+eaWB
	vr2/fHKsQCNJSHlOlb6WX21u8508Wybc2Gt2/RqNypKDtDgC4ug24WgmAZTw4xtGJBma3Yd/ADy
	AbuPT1NXpe6qD+jYrcVbvtaaPJbQzX8ACrja558VwhtTIGVEPPcboBxegQsXfyhriRCdRcrP8rh
	4fxd35I+88jLoYOYk3o3ZVrP9hjmj9e+gjgXqcrdUxS8kFe5p0AJI3KcbZQ67SB9cTofboFogUG
	ichf5e+/FElz580iKod5bXGQRzGLjuvQpCplhTmQ1YV72ni0bIf4v8XDKfH+cRHCqWv8rsXBzD3
	gKdVC39xMAle+8cSgQL7tzYK0cglXC0qHHoYNWcnc+c9CcadlZ+PdGMatNv7QGSTtaS4ohcGiWX
	MfFpWEQD+5G0vgjn/2KzblnFPwmErmGkW+sZMxa28YV4Yq10SGwbp2JSPldweRm/nrQ50HRYu3D
	LNXySLyqxp/4TJVc+1nM2QUYbNvAutGpzOtIjXEeOQakhL2OTj1kyS7r5TOukswxe6muym28mDu
	Cxkncti19sj1j1H8t5+B2CeGNsR5LwZGeulZwrKuXb2dP3NBYxr45VPulNdwVwg0fyARjUhg==
X-Received: by 2002:a05:622a:13d2:b0:537:dea7:adb1 with SMTP id d75a77b69052e-5602fbe78damr1700311cf.4.1797276838897;
        Mon, 14 Dec 2026 11:33:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 16/33] libselinux: fail getseuserbyname() when a user or group lookup fails
Date: Mon, 14 Dec 2026 14:32:35 -0500
Message-ID: <20261214193253.234257-16-stephen.smalley.work@gmail.com>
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

check_group() returns 0, its value for "not a member", when getgrnam_r()
fails, when an allocation fails and when getgrouplist() fails.
getseuserbyname() then skips the %group entry in seusers and succeeds
with the __default__ mapping, so a user who is confined only through a
group entry is mapped to the default SELinux user whenever the group
database cannot be read in the calling process, e.g. at the descriptor
limit or while the directory service that holds the group is
unavailable. getseuser() falls back to getseuserbyname() and is affected
in the same way.

get_default_gid() has the same flaw one step earlier: it returns
(gid_t)-1, its value for "no such user", when getpwnam_r() or its
allocation fails, which silently drops a match on the user's primary
group.

Make check_group() return -1 with errno set when membership cannot be
determined, and keep 0 for a group that does not exist or that the user
is not in. Make get_default_gid() report a failed lookup separately from
an unknown user, which keeps (gid_t)-1. In getseuserbyname(), remember
the first such error once a %group entry needs the answer and stop
consulting groups, since a later group or the default can no longer be
known to apply. Keep reading the file, because an entry for the user
itself never depended on group membership: libsemanage sorts %group
entries before user entries, so failing at once would lock out every
explicitly mapped user, root included, while a group is unavailable. If
no such entry is found, return -1 with the saved errno instead of the
default or the Linux user name. A group matched before the failing one
still wins, and a seusers file without %group entries does not need the
primary group, as before.

Before calling getgrouplist(), accept a user whose primary group the
group is, or who is listed as a member of it: getgrouplist() does not
report every error of the group database backends, and may then return
a list without the group, which would again fall through to the
default.

A non-zero return from getgrnam_r() or getpwnam_r() is now always an
error. With glibc that is the errno of the last configured service when
it reports itself unavailable, which includes ENOENT for a missing
/etc/group with "group: files".

Note for maintainers: failing closed reaches further than an exhausted
process. With a network service after "files", e.g. "passwd: files
sss" and "group: files sss" while sssd is stopped, a lookup of a name
that is not in the local files can return an error instead of "not
found". Once seusers has a %group entry, getseuserbyname() then fails
for every user without an entry of their own, local users included,
where it used to map them to __default__, so their logins fail while
the service is down. That is the price of not handing a user who is
confined through a group the default mapping, but it is a change of
availability that distributions may want to weigh.

Add a regression test that replaces the passwd and group lookups by
fakes and covers both APIs, members and non-members, failed user and
group lookups, the ERANGE retries, allocation failures, both
getgrouplist() failures, members found without getgrouplist(), an
absent group, group ordering, an entry for
the user itself and files without a default or without groups.

Reference: ANT-2026-DFM2Q3H7
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/seusers.c                    |  87 +++++-
 libselinux/tests/.gitignore                 |   1 +
 libselinux/tests/Makefile                   |   7 +-
 libselinux/tests/test_seuser_group_lookup.c | 325 ++++++++++++++++++++
 4 files changed, 404 insertions(+), 16 deletions(-)
 create mode 100644 libselinux/tests/test_seuser_group_lookup.c

diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index 8b7426fb4858..5c597f85603c 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -96,22 +96,23 @@ int require_seusers = 0;
 #include <pwd.h>
 #include <grp.h>
 
-static gid_t get_default_gid(const char *name)
+/* Stores the primary group of name in *gid, or (gid_t)-1 if there is no
+   such user. Returns -1 with errno set if the user cannot be looked up. */
+static int get_default_gid(const char *name, gid_t *gid)
 {
 	struct passwd pwstorage, *pwent = NULL;
-	gid_t gid = (gid_t)-1;
+	int rc;
 	/* Allocate space for the getpwnam_r buffer */
 	char *rbuf = NULL;
 	long rbuflen = sysconf(_SC_GETPW_R_SIZE_MAX);
 	if (rbuflen <= 0)
 		rbuflen = 1024;
 
+	*gid = (gid_t)-1;
 	for (;;) {
-		int rc;
-
 		rbuf = malloc(rbuflen);
 		if (rbuf == NULL)
-			break;
+			return -1;
 
 		rc = getpwnam_r(name, &pwstorage, rbuf, rbuflen, &pwent);
 		if (rc == ERANGE &&
@@ -120,18 +121,25 @@ static gid_t get_default_gid(const char *name)
 			continue;
 		}
 		if (rc == 0 && pwent)
-			gid = pwent->pw_gid;
+			*gid = pwent->pw_gid;
 
 		break;
 	}
 
 	free(rbuf);
-	return gid;
+	if (rc != 0) {
+		errno = rc;
+		return -1;
+	}
+	return 0;
 }
 
+/* Returns 1 if name is a member of group, 0 if it is not or there is no
+   such group, and -1 with errno set if membership cannot be determined. */
 static int check_group(const char *group, const char *name, const gid_t gid)
 {
 	int match = 0;
+	int saved_errno;
 	int i, ng = 0;
 	gid_t *groups = NULL;
 	struct group gbuf, *grent = NULL;
@@ -144,26 +152,43 @@ static int check_group(const char *group, const char *name, const gid_t gid)
 	while (1) {
 		rbuf = malloc(rbuflen);
 		if (rbuf == NULL)
-			return 0;
+			return -1;
 		int retval = getgrnam_r(group, &gbuf, rbuf, rbuflen, &grent);
 		if (retval == ERANGE && rbuflen < LONG_MAX / 2) {
 			free(rbuf);
 			rbuflen = rbuflen * 2;
-		} else if (retval != 0 || grent == NULL) {
+		} else if (retval != 0) {
+			errno = retval;
+			goto err;
+		} else if (grent == NULL) {
 			goto done;
 		} else {
 			break;
 		}
 	}
 
+	/*
+	 * A user whose primary group this is, or who is listed as a member,
+	 * needs no getgrouplist(), which does not report every error of the
+	 * group database backends.
+	 */
+	if (gid == grent->gr_gid)
+		match = 1;
+	for (i = 0; !match && grent->gr_mem && grent->gr_mem[i]; i++)
+		match = !strcmp(grent->gr_mem[i], name);
+	if (match)
+		goto done;
+
+	errno = 0;
 	if (getgrouplist(name, gid, NULL, &ng) < 0) {
 		if (ng == 0)
-			goto done;
+			goto err;
 		groups = calloc(ng, sizeof(*groups));
 		if (!groups)
-			goto done;
+			goto err;
+		errno = 0;
 		if (getgrouplist(name, gid, groups, &ng) < 0)
-			goto done;
+			goto err;
 	} else {
 		/* WTF?  ng was 0 and we didn't fail? Are we in 0 groups? */
 		goto done;
@@ -180,6 +205,13 @@ done:
 	free(groups);
 	free(rbuf);
 	return match;
+err:
+	/* getgrouplist() need not set errno, e.g. when the list has grown. */
+	saved_errno = errno ? errno : EAGAIN;
+	free(groups);
+	free(rbuf);
+	errno = saved_errno;
+	return -1;
 }
 
 int getseuserbyname(const char *name, char **r_seuser, char **r_level)
@@ -188,6 +220,8 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 	size_t size = 0;
 	char *buffer = NULL;
 	int rc;
+	int giderr = 0;
+	int grouperr = 0;
 	unsigned long lineno = 0;
 	int mls_enabled = is_selinux_mls_enabled();
 
@@ -199,7 +233,10 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 	char *defaultseuser = NULL;
 	char *defaultlevel = NULL;
 
-	gid_t gid = get_default_gid(name);
+	gid_t gid;
+
+	if (get_default_gid(name, &gid) < 0)
+		giderr = errno;
 
 	cfg = selinux_policy_fopen(selinux_usersconf_path(), "re");
 	if (!cfg)
@@ -222,11 +259,22 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 		if (!strcmp(username, name))
 			break;
 
-		if (username[0] == '%' && !groupseuser &&
-		    check_group(&username[1], name, gid)) {
+		/* Once a group lookup has failed, membership of the groups
+		   listed after it can no longer select the mapping. Without
+		   the primary group no membership can be ruled out at all. */
+		rc = 0;
+		if (username[0] == '%' && !groupseuser && !grouperr) {
+			if (giderr)
+				grouperr = giderr;
+			else
+				rc = check_group(&username[1], name, gid);
+		}
+		if (rc > 0) {
 			groupseuser = seuser;
 			grouplevel = level;
 		} else {
+			if (rc < 0)
+				grouperr = errno;
 			if (!defaultseuser &&
 			    !strcmp(username, "__default__")) {
 				defaultseuser = seuser;
@@ -255,6 +303,15 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 		return 0;
 	}
 
+	/* Only an entry for the user itself overrides a group mapping, so
+	   do not fall back to the default when group membership is unknown. */
+	if (grouperr) {
+		free(defaultseuser);
+		free(defaultlevel);
+		errno = grouperr;
+		return -1;
+	}
+
 	if (groupseuser) {
 		free(defaultseuser);
 		free(defaultlevel);
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index ba1cce650832..eff067d18466 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -25,3 +25,4 @@ test-restorecon-digest
 /test-avc-stale-locks
 /test-class-lookup-failure
 /test-restorecon-customizable
+/test-seuser-group-lookup
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index d385274927cc..36282541dbc3 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -55,6 +55,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-avc-stale-locks
 	./test-class-lookup-failure
 	./test-restorecon-customizable
+	./test-seuser-group-lookup
 
 clean:
 	rm -f test-context-level
@@ -73,6 +74,7 @@ clean:
 	rm -f test-precompiled-regex-anchoring
 	rm -f test-class-lookup-failure
 	rm -f test-restorecon-customizable
+	rm -f test-seuser-group-lookup
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -141,3 +143,6 @@ test-class-lookup-failure: test_class_lookup_failure.c ../src/libselinux.a
 
 test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw,--wrap=setfilecon_raw,--wrap=lsetfilecon_raw,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
+
+test-seuser-group-lookup: test_seuser_group_lookup.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=getpwnam_r,--wrap=getgrnam_r,--wrap=getgrouplist,--wrap=malloc,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_seuser_group_lookup.c b/libselinux/tests/test_seuser_group_lookup.c
new file mode 100644
index 000000000000..08303a2023fa
--- /dev/null
+++ b/libselinux/tests/test_seuser_group_lookup.c
@@ -0,0 +1,325 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <grp.h>
+#include <pwd.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+/*
+ * getseuserbyname() must not treat a failed user or group lookup as "not
+ * a member": only an entry for the user itself may still decide the mapping.
+ * The passwd and group databases are replaced by the fakes below, so the
+ * test depends on no host account and changes no host configuration.
+ */
+
+int __wrap_is_selinux_mls_enabled(void);
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result);
+int __wrap_getgrnam_r(const char *name, struct group *grp, char *buf,
+		      size_t buflen, struct group **result);
+int __wrap_getgrouplist(const char *user, gid_t group, gid_t *groups,
+			int *ngroups);
+void *__wrap_malloc(size_t size);
+void *__real_malloc(size_t size);
+void *__wrap_calloc(size_t nmemb, size_t size);
+void *__real_calloc(size_t nmemb, size_t size);
+
+#define GID_STAFF 100
+#define GID_CONFINED 200
+#define GID_OTHER 300
+
+enum fault {
+	FAULT_NONE,
+	FAULT_PWNAM, /* getpwnam_r() fails with EIO */
+	FAULT_PWNAM_RETRY, /* ... asks once for a larger buffer */
+	FAULT_PWNAM_RETRY_OOM, /* ... and that buffer cannot be allocated */
+	FAULT_GRNAM, /* getgrnam_r(fault_group) fails with EMFILE */
+	FAULT_GRNAM_RETRY, /* ... asks once for a larger buffer */
+	FAULT_GRNAM_RETRY_OOM, /* ... and that buffer cannot be allocated */
+	FAULT_LIST_NO_COUNT, /* getgrouplist() fails without a count */
+	FAULT_LIST_OOM, /* the group list cannot be allocated */
+	FAULT_LIST_GROWN, /* the group list grew between the two calls */
+};
+
+static enum fault fault;
+static const char *fault_group;
+static unsigned int grnam_calls, fault_hits, cases;
+static int fail_malloc, fail_calloc;
+
+int __wrap_is_selinux_mls_enabled(void)
+{
+	return 1;
+}
+
+int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
+		      size_t buflen, struct passwd **result)
+{
+	static size_t first_buflen;
+
+	(void)buf;
+	*result = NULL;
+	if (fault == FAULT_PWNAM) {
+		fault_hits++;
+		return EIO;
+	}
+	if (fault == FAULT_PWNAM_RETRY || fault == FAULT_PWNAM_RETRY_OOM) {
+		if (!fault_hits++) {
+			first_buflen = buflen;
+			fail_malloc = fault == FAULT_PWNAM_RETRY_OOM;
+			return ERANGE;
+		}
+		assert(buflen == 2 * first_buflen);
+	}
+	if (strcmp(name, "alice") && strcmp(name, "bob"))
+		return 0;
+	memset(pwd, 0, sizeof(*pwd));
+	pwd->pw_gid = strcmp(name, "alice") ? GID_OTHER : GID_STAFF;
+	*result = pwd;
+	return 0;
+}
+
+int __wrap_getgrnam_r(const char *name, struct group *grp, char *buf,
+		      size_t buflen, struct group **result)
+{
+	static size_t first_buflen;
+
+	(void)buf;
+	grnam_calls++;
+	*result = NULL;
+	if (fault_group && !strcmp(name, fault_group)) {
+		if (fault == FAULT_GRNAM) {
+			fault_hits++;
+			return EMFILE;
+		}
+		if (fault == FAULT_GRNAM_RETRY ||
+		    fault == FAULT_GRNAM_RETRY_OOM) {
+			if (!fault_hits++) {
+				first_buflen = buflen;
+				fail_malloc = fault == FAULT_GRNAM_RETRY_OOM;
+				return ERANGE;
+			}
+			assert(buflen == 2 * first_buflen);
+		}
+	}
+	static char dave[] = "dave";
+	static char *confined_members[] = { dave, NULL };
+
+	memset(grp, 0, sizeof(*grp));
+	if (!strcmp(name, "staff")) {
+		grp->gr_gid = GID_STAFF;
+	} else if (!strcmp(name, "confined")) {
+		grp->gr_gid = GID_CONFINED;
+		grp->gr_mem = confined_members;
+	} else {
+		return 0;
+	}
+	*result = grp;
+	return 0;
+}
+
+/*
+ * alice: primary group staff, also in confined; anyone else: primary only.
+ * dave, who has no passwd entry, is also in confined, and is listed as a
+ * member of it.
+ */
+int __wrap_getgrouplist(const char *user, gid_t group, gid_t *groups,
+			int *ngroups)
+{
+	gid_t list[2] = { group, GID_CONFINED };
+	int n = strcmp(user, "alice") && strcmp(user, "dave") ? 1 : 2;
+
+	if (fault == FAULT_LIST_NO_COUNT) {
+		fault_hits++;
+		errno = ENOMEM;
+		return -1;
+	}
+	if (fault == FAULT_LIST_OOM && !groups)
+		fail_calloc = 1;
+	if (fault == FAULT_LIST_GROWN && groups) {
+		fault_hits++;
+		n = *ngroups + 1;
+	}
+	if (*ngroups < n) {
+		*ngroups = n;
+		return -1;
+	}
+	memcpy(groups, list, n * sizeof(*groups));
+	*ngroups = n;
+	return n;
+}
+
+void *__wrap_malloc(size_t size)
+{
+	if (fail_malloc) {
+		fail_malloc = 0;
+		fault_hits++;
+		errno = ENOMEM;
+		return NULL;
+	}
+	return __real_malloc(size);
+}
+
+void *__wrap_calloc(size_t nmemb, size_t size)
+{
+	if (fail_calloc) {
+		fail_calloc = 0;
+		fault_hits++;
+		errno = ENOMEM;
+		return NULL;
+	}
+	return __real_calloc(nmemb, size);
+}
+
+static void put_file(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+/*
+ * Look up name with the given fault injected for group.  A NULL seuser
+ * means the lookup must fail with error and leave the results untouched.
+ */
+static void run_case(int api, const char *name, enum fault how,
+		     const char *group, const char *seuser, const char *level,
+		     int error, unsigned int lookups)
+{
+	char *sentinel = (char *)&cases;
+	char *r_seuser = sentinel, *r_level = sentinel;
+	int rc;
+
+	fault = how;
+	fault_group = group;
+	grnam_calls = fault_hits = 0;
+	errno = 0;
+	if (api == 0)
+		rc = getseuserbyname(name, &r_seuser, &r_level);
+	else
+		rc = getseuser(name, "login", &r_seuser, &r_level);
+	assert(!fail_malloc && !fail_calloc);
+	assert(grnam_calls == lookups);
+	if (seuser) {
+		assert(rc == 0);
+		assert(!strcmp(r_seuser, seuser));
+		if (level)
+			assert(r_level && !strcmp(r_level, level));
+		else
+			assert(!r_level);
+		free(r_seuser);
+		free(r_level);
+	} else {
+		assert(fault_hits);
+		assert(rc == -1);
+		assert(errno == error);
+		assert(r_seuser == sentinel && r_level == sentinel);
+	}
+	cases++;
+}
+
+int main(void)
+{
+	char root[] = "/tmp/selinux-seuser-group-XXXXXX";
+	char seusers[256];
+	/* libsemanage sorts seusers by name: groups, default, then users. */
+	const char *group_first = "%confined:group_u:s0\n"
+				  "__default__:default_u:s0-s0:c0.c1023\n"
+				  "carol:carol_u:s0:c1\n";
+
+	assert(mkdtemp(root));
+	assert(snprintf(seusers, sizeof(seusers), "%s/seusers", root) > 0);
+	assert(selinux_set_policy_root(root) == 0);
+
+	for (int api = 0; api < 2; api++) {
+		put_file(seusers, group_first);
+
+		/* Working lookups: member, non-member, buffer retry. */
+		run_case(api, "alice", FAULT_NONE, NULL, "group_u", "s0", 0, 1);
+		run_case(api, "bob", FAULT_NONE, NULL, "default_u",
+			 "s0-s0:c0.c1023", 0, 1);
+		run_case(api, "alice", FAULT_GRNAM_RETRY, "confined", "group_u",
+			 "s0", 0, 2);
+
+		/* Membership unknown: fail, whoever is asked about. */
+		run_case(api, "alice", FAULT_GRNAM, "confined", NULL, NULL,
+			 EMFILE, 1);
+		run_case(api, "bob", FAULT_GRNAM, "confined", NULL, NULL,
+			 EMFILE, 1);
+		run_case(api, "alice", FAULT_GRNAM_RETRY_OOM, "confined", NULL,
+			 NULL, ENOMEM, 1);
+		run_case(api, "alice", FAULT_LIST_NO_COUNT, NULL, NULL, NULL,
+			 ENOMEM, 1);
+		run_case(api, "alice", FAULT_LIST_OOM, NULL, NULL, NULL, ENOMEM,
+			 1);
+		run_case(api, "alice", FAULT_LIST_GROWN, NULL, NULL, NULL,
+			 EAGAIN, 1);
+
+		/* A listed member needs no group list, which may hide errors. */
+		run_case(api, "dave", FAULT_NONE, NULL, "group_u", "s0", 0, 1);
+		run_case(api, "dave", FAULT_LIST_NO_COUNT, NULL, "group_u",
+			 "s0", 0, 1);
+
+		/* Primary group unknown: no group can be ruled out. */
+		run_case(api, "alice", FAULT_PWNAM_RETRY, NULL, "group_u", "s0",
+			 0, 1);
+		run_case(api, "alice", FAULT_PWNAM, NULL, NULL, NULL, EIO, 0);
+		run_case(api, "bob", FAULT_PWNAM, NULL, NULL, NULL, EIO, 0);
+		run_case(api, "bob", FAULT_PWNAM_RETRY_OOM, NULL, NULL, NULL,
+			 ENOMEM, 0);
+
+		/* An entry for the user itself needs no group. */
+		run_case(api, "carol", FAULT_GRNAM, "confined", "carol_u",
+			 "s0:c1", 0, 1);
+		run_case(api, "carol", FAULT_PWNAM, NULL, "carol_u", "s0:c1", 0,
+			 0);
+
+		/* A group that does not exist is skipped, not an error. */
+		put_file(seusers, "%missing:missing_u:s0\n"
+				  "%confined:group_u:s0\n"
+				  "__default__:default_u:s0\n");
+		run_case(api, "alice", FAULT_NONE, NULL, "group_u", "s0", 0, 2);
+		run_case(api, "bob", FAULT_NONE, NULL, "default_u", "s0", 0, 2);
+
+		/* The first matching group wins; later ones are not read. */
+		put_file(seusers, "%staff:staff_u:s0\n"
+				  "%confined:group_u:s0\n"
+				  "__default__:default_u:s0\n");
+		run_case(api, "alice", FAULT_GRNAM, "confined", "staff_u", "s0",
+			 0, 1);
+		/* So does a user whose primary group it is. */
+		run_case(api, "alice", FAULT_LIST_NO_COUNT, NULL, "staff_u",
+			 "s0", 0, 1);
+		run_case(api, "bob", FAULT_GRNAM, "confined", NULL, NULL,
+			 EMFILE, 2);
+
+		/* A later group must not stand in for the unknown one. */
+		put_file(seusers, "%confined:group_u:s0\n"
+				  "%staff:staff_u:s0\n"
+				  "__default__:default_u:s0\n");
+		run_case(api, "alice", FAULT_NONE, NULL, "group_u", "s0", 0, 1);
+		run_case(api, "alice", FAULT_GRNAM, "confined", NULL, NULL,
+			 EMFILE, 1);
+
+		/* Nor the Linux user name when there is no default. */
+		put_file(seusers, "%confined:group_u:s0\n");
+		run_case(api, "bob", FAULT_NONE, NULL, "bob", NULL, 0, 1);
+		run_case(api, "bob", FAULT_GRNAM, "confined", NULL, NULL,
+			 EMFILE, 1);
+
+		/* Without group entries the primary group is not needed. */
+		put_file(seusers, "__default__:default_u:s0\n");
+		run_case(api, "alice", FAULT_PWNAM, NULL, "default_u", "s0", 0,
+			 0);
+	}
+
+	assert(unlink(seusers) == 0);
+	assert(rmdir(root) == 0);
+	printf("PASS %u seuser group lookup cases\n", cases);
+	return 0;
+}
-- 
2.56.1

