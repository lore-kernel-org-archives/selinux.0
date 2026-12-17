Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531657;
	b=ogv6z0HNhmVsFG5AOYNLamlrhP5uXJ8TSHgm1p+dwd3WahvwfBum7dspVu8FFWNaqd7W
	 tuloqkG6vafnm31zetweVit/ww/pSmw/EZDFF6EHKCyW/Gu2Fl6hXC4ZWOuvfpYJNfXKi
	 oyKoIuycP0BmxqRZ/0zdzEQcMr+MyojZ9tMIJBxwvoxINrRLPMOG9+E6xNbbwlq+v39vn
	 DVh3thZzk0C2tu2++8fQyZlRIF3aMuV4fpZjQg/RIsadm9DzYtK2oxn4k2tSc2MvHaVR4
	 /FAwTacRZnHXODnK8U3xC7BTUkIM+NRt/Uh6AQPCCameR3vGzCQmR5qf059csJefq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BCLaPxBhEgdD5QTI4fA4R3UYwLN2fgE+iDL+nzOnRio=;
	b=vUycBYJM4aaF4cWPmSNgbJYg5emVTdjIx8VL0aIrsdhAW9vb8VBHmEAJLIxnLb3rfYsA
	 BcnCUu/ViJ90up35P3TcoEkmYOBU72c1fZ6XV8fvMxfP8AzlvsMVU9TeV8kUElnlwhm5S
	 M/IzaN63rbpdOrO2peRzUW5KYt7SNFweoiR/6qxExybSqwTFd34Ivv1DqErPWLNwpBrOe
	 o803W1WT4iZLG+GRSxT+QTekw+tOYSV9ZQ5LSbJAJclwWMo0BasaMPj19l/8TLtGY3tEU
	 i4D5wHOsJFP1k4EsO7QqK1BY51DPP/7NPOWpcIzgw7r+DSW3p23YzaNVMH8mOruD2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQJPTbxr;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF0A606A323
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF0A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQJPTbxr
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5601f4d41eeso14715191cf.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531656; x=1798136456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCLaPxBhEgdD5QTI4fA4R3UYwLN2fgE+iDL+nzOnRio=;
        b=kQJPTbxr9Xh3mrS7D856oF+n4GFU+EvW+6yzEPRYW0BQTkzCrFy6RMyiVQHcRn/rJu
         2Xff4BArxe9EttzXK0uZgR9BH0ayAzQDPE+35+nOA9Hwv6CUa/MrDP1PKZfdvXEKNPSx
         NBjuDfHgXtHUfhg8c3Gl+5kuBB3ODe5US+mfJ5k0a3UpY1BhhITocyTbNMbznNEnW4LL
         sdsjVhDdOnNcVOpeoWMB2lNKJxZaKkKNZitlrFCcdxxHyFTqKYg5T2K+MO0Ou59KOd8X
         LMeejILJaowbccR7n8fm014J1ER5mWJd0Z5MkjYU0RBBEf2rJSublEbka3m4Boy+MhzW
         0lyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531656; x=1798136456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCLaPxBhEgdD5QTI4fA4R3UYwLN2fgE+iDL+nzOnRio=;
        b=g1ZLBWsGrDbHAviVTV8xJbF1p8Q68fA/RUm/I/Domcp2m0F9Kvl6FRDD5ucy+7t190
         r8w/++Pk5V4LRDyzV8A5ULqBq4TVHnL4RPiNym0BhgLc7F162+frdppGaPLrro8kdCcj
         IniUh+1ybQxZg62hXogGEmbBsXiLkqQPFedv/mTNHz2XINme1HGZmAOaRBATK7PqRzo/
         9Uk3m0MAk/M0SUOo7+qOy6IzlgcKZ74INJzQLejWJdUMv9N83KMrUOomXLoMtvpxH//h
         471X+Z52FArmKcr3O3btIWI7DeTD2y1A5RkAMqyYAPQK3QkTMiZKhb1LHvwZKI4Xv5O0
         P17w==
X-Gm-Message-State: AB4q+uEPZnX03xFnPrbdCQP3ZJPKTH0BilXrkfN3z9zK+SNhpZVIeFaY
	wlpzgq9ZkrRXo5tSxlfNgBkmaRLlQ3Djnz7H/iM291TEKYU2TXFz6A2v66PBkyvC
X-Gm-Gg: AZFdTZcLa4tVIeAciY066zSWXWnowyezsyLsDXcHfo1Tz81TFhIbX4cmH/rz4nPgJ/3
	HQxCanNmIwugf5/5i+J3Hew3F431zWUaSWuUTC3fq87r+o8hEKOD4+oilyf1C0QONmRsQ1T/BCW
	A3SU9IR5kdE9/iBd2ElyBNn1Vz3cUXpW5m8TCT80EEwzeZgXkN0td3samJqhqFwqbuQF9x/68w3
	OVSQwKUZg5X0kYO/uMfSdi2iiriPbwIu3Po6c63/P/ssRsQf2f/LGYll51qU/p+1fSYJBcg62Y0
	T9mM+BPIS4+sqa7oS8tzDmvHoYu6WzTIkm+FRgNMNoHEuty7vXdiyjk7VQlHdQwaH+KstunFbM6
	bIgqNNqC1WP6seoMNbDj5gV8kreGH79FghuVZTvqhz4rAIQM4Kh2BU1e2LH131vnjAK0Le+yfMX
	UPGD2pNN/gDOL3vUSNi0nWSpLeYvwoWOOGDfoud2jMEA99gxIdAWYYo+4YCR+XjgdxVO9VV0mT9
	5c54dzUKeiAnXQTIcRNFaRm1YmljOLfbqt1Dvhrm7dDtkK9y/D0PfCYv0l4oGcX3d8DYbDSbHCw
	okSLNttpUv0Fopg8pk1tKbp3aoYKbTmDdyUDLHha+ecZOKp/Uk/W6QDr2mMIB61pBwdt6hdgfvh
	o4gdTk/dgvpvX74bFmedi02fr8dVDUfUA9NoeQyeu2Sbqcumzb7czxJCVpi3UcHtm/rfBF/EWS2
	nuHhM9vThKaLtnrjinNNPDa1TY/dHXPl2HFqD1jG7lWCMNX7Cn9CeKWlFGOOwwcerGPe6/
X-Received: by 2002:a05:622a:509:b0:560:2bff:4e55 with SMTP id d75a77b69052e-56050a2698dmr43038361cf.32.1797531655117;
        Thu, 17 Dec 2026 10:20:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm50920381cf.15.2026.12.17.10.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v7 12/13] libselinux: fail getseuserbyname() when a lookup or seusers read fails
Date: Thu, 17 Dec 2026 13:20:29 -0500
Message-ID: <20261217182031.1937041-12-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
References: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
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

getgrouplist() does not report every error of the group database
backends, and may then return a list without the group, which would again
fall through to the default. The members listed in the group entry show
some of these cases: if the user is one of them, but the group is missing
from the list, log an error and treat the membership as unknown. Neither
answer can be preferred, as either mapping may be the less restricted
one. A user who is only in the result of getgrouplist() is a member, as
before, since not all backends list the members of a group. If the result
lacks such a group because of an unreported error, nothing shows it, and
the user still gets the default.

The two answers can also differ permanently, e.g. if an "initgroups:"
line in nsswitch.conf leaves out a service that "group:" uses. The lookup
then always fails for the users concerned, unless they have an entry of
their own; the message names the user and the group.

A non-zero return from getgrnam_r() or getpwnam_r() is now always an
error. With glibc that is the errno of the last configured service when
it reports itself unavailable, which includes ENOENT for a missing
/etc/group with "group: files".

The seusers file itself needs the same care. Every failure to open it was
taken as "there are no mappings", and the Linux user name returned as the
SELinux user, e.g. with EMFILE. For some names, like root, such an SELinux
user can exist. A read error was taken for the end of the file, and running
out of memory while an entry is parsed for a malformed line, which is
skipped: in both cases a user with an entry of their own could get the
default mapping, as libsemanage writes those entries after __default__.

Use the Linux user name only if seusers does not exist and REQUIRESEUSERS
is not enabled, and fail with the error otherwise. This includes EACCES if
no configuration root has a copy that can be opened: a caller that may not
read seusers was given the Linux user name until now and gets an error
instead. As before, a copy that may not be read is passed over if a later
root has a readable one. Fail as well if reading stops before the end of
the file, unless the entry for the user was already found. If a read fails
in the middle of a line, glibc's getline() returns the part before the
error like a complete line and sets the error indicator of the stream.
Check that before parsing a line, as the SELinux user or the level in it
may be cut short. Document the failures in getseuserbyname(3).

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
getgrouplist() failures, conflicting and initgroups-only members, an
absent group, group ordering, an entry for the user itself, files without
a default or without groups, and a seusers file that is missing, cannot be
opened or read, or is cut short in the middle of an entry.

Reference: ANT-2026-DFM2Q3H7
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/getseuserbyname.3       |  29 +-
 libselinux/src/seusers.c                    | 156 +++++-
 libselinux/tests/.gitignore                 |   1 +
 libselinux/tests/Makefile                   |   7 +-
 libselinux/tests/test_seuser_group_lookup.c | 565 ++++++++++++++++++++
 5 files changed, 732 insertions(+), 26 deletions(-)
 create mode 100644 libselinux/tests/test_seuser_group_lookup.c

diff --git a/libselinux/man/man3/getseuserbyname.3 b/libselinux/man/man3/getseuserbyname.3
index c231e65fb281..52e225bea153 100644
--- a/libselinux/man/man3/getseuserbyname.3
+++ b/libselinux/man/man3/getseuserbyname.3
@@ -28,6 +28,33 @@ is set appropriately.
 The errors documented for the
 .BR stat (2)
 system call are also applicable here.
+
+The
+.I seusers
+file is looked up in each configuration root, see
+.BR selinux_policy_open (3).
+A copy that does not exist or may not be accessed
+.RB ( EACCES )
+is passed over if a later root has one that can be opened.
+
+If no root has the file, the Linux username is returned as the SELinux
+username, with no level, unless
+.B REQUIRESEUSERS
+is enabled in
+.IR /etc/selinux/config :
+the function fails then.  If no copy can be opened and access to at least one
+was refused, or if opening the file fails with any other error, for example
+.BR EMFILE ,
+the function always fails.  If reading the file fails, the function fails
+unless the entry for the Linux user was read before the error.
+
+An entry for the Linux user itself takes precedence over the entries for
+groups, and these over the default entry.  If the file has an entry for a group
+and the user or group database cannot be read, so that it is not known whether
+the user is a member, the function fails instead of using the default entry,
+unless there is an entry for the user itself or a group listed before matches.
+This can happen for any user without an entry of their own, for example while a
+network service that provides groups is unavailable.
 .
 .SH "SEE ALSO"
-.BR selinux "(8)"
+.BR selinux "(8), " selinux_config "(5), " selinux_policy_open "(3)"
diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index 8b7426fb4858..582d6e8be332 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -15,7 +15,8 @@
 #include "callbacks.h"
 
 /* Process line from seusers.conf and split into its fields.
-   Returns 0 on success, -1 on comments, and -2 on error. */
+   Returns 0 on success, -1 on comments, -2 on a malformed line, and -3
+   if memory runs out. */
 static int process_seusers(const char *buffer, char **luserp, char **seuserp,
 			   char **levelp, int mls_enabled)
 {
@@ -23,9 +24,10 @@ static int process_seusers(const char *buffer, char **luserp, char **seuserp,
 	char *luser = NULL, *seuser = NULL, *level = NULL;
 	char *start, *end;
 	int mls_found = 1;
+	int rc = -2;
 
 	if (!newbuf)
-		goto err;
+		return -3;
 
 	start = newbuf;
 	while (isspace((unsigned char)*start))
@@ -40,8 +42,10 @@ static int process_seusers(const char *buffer, char **luserp, char **seuserp,
 	*end = 0;
 
 	luser = strdup(start);
-	if (!luser)
+	if (!luser) {
+		rc = -3;
 		goto err;
+	}
 
 	start = end + 1;
 	end = strchr(start, ':');
@@ -55,8 +59,10 @@ static int process_seusers(const char *buffer, char **luserp, char **seuserp,
 	*end = 0;
 
 	seuser = strdup(start);
-	if (!seuser)
+	if (!seuser) {
+		rc = -3;
 		goto err;
+	}
 
 	if (!strcmp(seuser, ""))
 		goto err;
@@ -71,8 +77,10 @@ static int process_seusers(const char *buffer, char **luserp, char **seuserp,
 	*end = 0;
 
 	level = strdup(start);
-	if (!level)
+	if (!level) {
+		rc = -3;
 		goto err;
+	}
 
 	if (!strcmp(level, ""))
 		goto err;
@@ -88,7 +96,7 @@ err:
 	free(luser);
 	free(seuser);
 	free(level);
-	return -2; /* error */
+	return rc;
 }
 
 int require_seusers = 0;
@@ -96,22 +104,23 @@ int require_seusers = 0;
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
@@ -120,18 +129,26 @@ static gid_t get_default_gid(const char *name)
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
-	int match = 0;
+	int match = 0, listed = 0;
+	int saved_errno;
+	const int entry_errno = errno;
 	int i, ng = 0;
 	gid_t *groups = NULL;
 	struct group gbuf, *grent = NULL;
@@ -144,29 +161,42 @@ static int check_group(const char *group, const char *name, const gid_t gid)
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
 
+	/* getgrouplist() always includes the primary group. */
+	if (gid == grent->gr_gid) {
+		match = 1;
+		goto done;
+	}
+	for (i = 0; !listed && grent->gr_mem && grent->gr_mem[i]; i++)
+		listed = !strcmp(grent->gr_mem[i], name);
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
-		goto done;
+		ng = 0;
 	}
 
 	for (i = 0; i < ng; i++) {
@@ -176,10 +206,33 @@ static int check_group(const char *group, const char *name, const gid_t gid)
 		}
 	}
 
+	/*
+	 * getgrouplist() does not report every error of the group database
+	 * backends, and leaves out the groups of the failed ones. It is the
+	 * other way round for a user who is only in its result: not all
+	 * backends list the members of a group.
+	 */
+	if (listed) {
+		selinux_log(
+			SELINUX_ERROR,
+			"%s is listed as a member of group %s, but the group is missing from the groups of the user\n",
+			name, group);
+		errno = EIO;
+		goto err;
+	}
+
 done:
 	free(groups);
 	free(rbuf);
+	errno = entry_errno;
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
@@ -188,6 +241,9 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 	size_t size = 0;
 	char *buffer = NULL;
 	int rc;
+	int giderr = 0;
+	int grouperr = 0;
+	int readerr = 0;
 	unsigned long lineno = 0;
 	int mls_enabled = is_selinux_mls_enabled();
 
@@ -199,14 +255,26 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 	char *defaultseuser = NULL;
 	char *defaultlevel = NULL;
 
-	gid_t gid = get_default_gid(name);
+	gid_t gid;
+
+	if (get_default_gid(name, &gid) < 0)
+		giderr = errno;
 
 	cfg = selinux_policy_fopen(selinux_usersconf_path(), "re");
-	if (!cfg)
+	if (!cfg) {
+		/* Only a missing file means that there are no mappings. */
+		if (errno != ENOENT)
+			return -1;
 		goto nomatch;
+	}
 
 	__fsetlocking(cfg, FSETLOCKING_BYCALLER);
 	while (getline(&buffer, &size, cfg) > 0) {
+		/* If a read fails in the middle of a line, getline() returns
+		   the part before the error: do not take it for an entry. */
+		if (ferror(cfg))
+			break;
+
 		++lineno;
 		rc = process_seusers(buffer, &username, &seuser, &level,
 				     mls_enabled);
@@ -219,14 +287,30 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 			continue;
 		}
 
+		if (rc == -3) {
+			readerr = ENOMEM;
+			break;
+		}
+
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
@@ -241,6 +325,21 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 		seuser = NULL;
 	}
 
+	/* getline() also returns -1 on an error. An entry for the user, which
+	   overrides the others, may be in the part that was not read. */
+	if (!seuser && !readerr && (ferror(cfg) || !feof(cfg)))
+		readerr = errno ? errno : EIO;
+	if (readerr) {
+		free(buffer);
+		fclose(cfg);
+		free(defaultseuser);
+		free(defaultlevel);
+		free(groupseuser);
+		free(grouplevel);
+		errno = readerr;
+		return -1;
+	}
+
 	free(buffer);
 	fclose(cfg);
 
@@ -255,6 +354,15 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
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
index 3dd549132308..9256fb198152 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -29,6 +29,7 @@ test-restorecon-digest
 /test-class-lookup-failure
 /test-restorecon-customizable
 /test-customizable-load
+/test-seuser-group-lookup
 /test-none-precedence
 /test-regex-stems
 /test-label-read-error
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index b5e18b64dbd4..15bb968f75bb 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-none-precedence test-regex-stems test-label-read-error
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -59,6 +59,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-class-lookup-failure
 	./test-restorecon-customizable
 	./test-customizable-load
+	./test-seuser-group-lookup
 	./test-none-precedence ../utils/sefcontext_compile
 	./test-regex-stems ../utils/sefcontext_compile
 	./test-label-read-error ../utils/sefcontext_compile
@@ -84,6 +85,7 @@ clean:
 	rm -f test-class-lookup-failure
 	rm -f test-restorecon-customizable
 	rm -f test-customizable-load
+	rm -f test-seuser-group-lookup
 	rm -f test-none-precedence
 	rm -f test-regex-stems
 	rm -f test-label-read-error
@@ -171,6 +173,9 @@ test: test-customizable-load
 test-customizable-load: test_customizable_load.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
 
+test-seuser-group-lookup: test_seuser_group_lookup.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=getpwnam_r,--wrap=getgrnam_r,--wrap=getgrouplist,--wrap=malloc,--wrap=calloc,--wrap=getline,--wrap=__getdelim,--wrap=strdup,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
+
 test-none-precedence: test_none_precedence.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_seuser_group_lookup.c b/libselinux/tests/test_seuser_group_lookup.c
new file mode 100644
index 000000000000..478f281c22b4
--- /dev/null
+++ b/libselinux/tests/test_seuser_group_lookup.c
@@ -0,0 +1,565 @@
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <grp.h>
+#include <pwd.h>
+#include <stdarg.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/resource.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+/*
+ * getseuserbyname() must not treat a failed user or group lookup as "not
+ * a member": only an entry for the user itself may still decide the mapping.
+ * Nor may it treat a seusers file that cannot be read as missing or complete.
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
+/* getline(3) is an inline wrapper of __getdelim() in optimized glibc builds. */
+ssize_t __real___getdelim(char **line, size_t *n, int delim, FILE *fp);
+ssize_t __wrap___getdelim(char **line, size_t *n, int delim, FILE *fp);
+ssize_t __wrap_getline(char **line, size_t *n, FILE *fp);
+char *__wrap_strdup(const char *str);
+char *__real_strdup(const char *str);
+FILE *__wrap_fopen(const char *path, const char *mode);
+FILE *__real_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen64(const char *path, const char *mode);
+FILE *__real_fopen64(const char *path, const char *mode);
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
+	FAULT_LIST_PARTIAL, /* the group list lacks a group, without an error */
+	FAULT_SEUSERS_OPEN, /* no descriptor is left to open seusers */
+	FAULT_SEUSERS_PERM, /* seusers must not be read */
+	FAULT_SEUSERS_READ, /* reading seusers fails after the default */
+	FAULT_SEUSERS_CUT, /* reading seusers fails after the text cut */
+	FAULT_SEUSERS_OOM, /* the entry of carol cannot be copied */
+	FAULT_SEUSERS_REQUIRED, /* REQUIRESEUSERS=1, without seusers */
+};
+
+static enum fault fault;
+static const char *fault_group;
+static unsigned int grnam_calls, fault_hits, cases;
+static int fail_malloc, fail_calloc;
+static unsigned int logged;
+static char seusers[256];
+/* Set by libselinux from REQUIRESEUSERS in the configuration. */
+extern int require_seusers;
+static const char *cut;
+static int oom_at; /* the copy to fail: line, name, SELinux user, level */
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	char msg[256];
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(msg, sizeof(msg), fmt, ap);
+	va_end(ap);
+	if (type == SELINUX_ERROR && strstr(msg, "dave") &&
+	    strstr(msg, "group confined"))
+		logged++;
+	return 0;
+}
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
+	if (fault == FAULT_LIST_PARTIAL) {
+		fault_hits++;
+		n = 1;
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
+static ssize_t next_line(char **line, size_t *n, int delim, FILE *fp)
+{
+	static int pending;
+	ssize_t rc;
+
+	if (pending) {
+		pending = 0;
+		fault_hits++;
+		errno = EIO;
+		return -1;
+	}
+	rc = __real___getdelim(line, n, delim, fp);
+	if (fault == FAULT_SEUSERS_READ && rc > 0 &&
+	    !strncmp(*line, "__default__:", 12))
+		pending = 1;
+	return rc;
+}
+
+ssize_t __wrap___getdelim(char **line, size_t *n, int delim, FILE *fp)
+{
+	return next_line(line, n, delim, fp);
+}
+
+ssize_t __wrap_getline(char **line, size_t *n, FILE *fp)
+{
+	return next_line(line, n, '\n', fp);
+}
+
+/* Return the text cut with the first read, and fail the second one. */
+static ssize_t cut_read(void *cookie, char *buf, size_t size)
+{
+	bool *done = cookie;
+	size_t len = strlen(cut);
+
+	if (*done) {
+		fault_hits++;
+		errno = EIO;
+		return -1;
+	}
+	*done = true;
+	assert(size >= len);
+	memcpy(buf, cut, len);
+	return len;
+}
+
+static FILE *open_cut(const char *path, const char *mode)
+{
+	static bool done;
+
+	if (fault != FAULT_SEUSERS_CUT || strcmp(path, seusers) ||
+	    mode[0] != 'r')
+		return NULL;
+	done = false;
+	return fopencookie(&done, "r",
+			   (cookie_io_functions_t){ .read = cut_read });
+}
+
+FILE *__wrap_fopen(const char *path, const char *mode)
+{
+	FILE *fp = open_cut(path, mode);
+
+	return fp ? fp : __real_fopen(path, mode);
+}
+
+FILE *__wrap_fopen64(const char *path, const char *mode)
+{
+	FILE *fp = open_cut(path, mode);
+
+	return fp ? fp : __real_fopen64(path, mode);
+}
+
+char *__wrap_strdup(const char *str)
+{
+	static int copies = -1;
+
+	if (fault == FAULT_SEUSERS_OOM) {
+		if (!strncmp(str, "carol:", 6))
+			copies = 0;
+		else if (copies >= 0)
+			copies++;
+		if (copies == oom_at) {
+			copies = -1;
+			fault_hits++;
+			errno = ENOMEM;
+			return NULL;
+		}
+	}
+	return __real_strdup(str);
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
+	struct rlimit limit, none;
+	int rc, saved_errno;
+
+	fault = how;
+	fault_group = group;
+	grnam_calls = fault_hits = 0;
+	require_seusers = how == FAULT_SEUSERS_REQUIRED;
+	if (require_seusers)
+		fault_hits++;
+	if (how == FAULT_SEUSERS_OPEN) {
+		assert(getrlimit(RLIMIT_NOFILE, &limit) == 0);
+		none = limit;
+		none.rlim_cur = 0;
+		assert(setrlimit(RLIMIT_NOFILE, &none) == 0);
+		fault_hits++;
+	} else if (how == FAULT_SEUSERS_PERM) {
+		assert(chmod(seusers, 0) == 0);
+		fault_hits++;
+	}
+	errno = ERANGE;
+	if (api == 0)
+		rc = getseuserbyname(name, &r_seuser, &r_level);
+	else
+		rc = getseuser(name, "login", &r_seuser, &r_level);
+	saved_errno = errno;
+	if (how == FAULT_SEUSERS_OPEN)
+		assert(setrlimit(RLIMIT_NOFILE, &limit) == 0);
+	else if (how == FAULT_SEUSERS_PERM)
+		assert(chmod(seusers, 0600) == 0);
+	errno = saved_errno;
+	assert(!fail_malloc && !fail_calloc);
+	assert(grnam_calls == lookups);
+	if (seuser) {
+		assert(rc == 0);
+		/* A lookup that succeeds does not clear errno. */
+		assert(how != FAULT_NONE || errno != 0);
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
+	/* libsemanage sorts seusers by name: groups, default, then users. */
+	const char *group_first = "%confined:group_u:s0\n"
+				  "__default__:default_u:s0-s0:c0.c1023\n"
+				  "carol:carol_u:s0:c1\n";
+
+	assert(mkdtemp(root));
+	assert(snprintf(seusers, sizeof(seusers), "%s/seusers", root) > 0);
+	assert(selinux_set_policy_root(root) == 0);
+
+	selinux_set_callback(SELINUX_CB_LOG, (union selinux_callback){
+						     .func_log = log_callback,
+					     });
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
+		/*
+		 * A listed member whose group list lacks the group, or cannot
+		 * be read, gets neither mapping: either may be the wrong one.
+		 * A member who is only in the group list (alice) is not a
+		 * conflict, but if the list lacks the group nothing shows it.
+		 */
+		run_case(api, "dave", FAULT_NONE, NULL, "group_u", "s0", 0, 1);
+		logged = 0;
+		run_case(api, "dave", FAULT_LIST_PARTIAL, NULL, NULL, NULL, EIO,
+			 1);
+		assert(logged == 1);
+		run_case(api, "dave", FAULT_LIST_NO_COUNT, NULL, NULL, NULL,
+			 ENOMEM, 1);
+		run_case(api, "alice", FAULT_LIST_PARTIAL, NULL, "default_u",
+			 "s0-s0:c0.c1023", 0, 1);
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
+		put_file(seusers, "%confined:group_u:s0\n"
+				  "__default__:default_u:s0\n"
+				  "dave:dave_u:s0\n");
+		run_case(api, "dave", FAULT_LIST_PARTIAL, NULL, "dave_u", "s0",
+			 0, 1);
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
+
+		/*
+		 * If seusers cannot be read, neither the default nor the name
+		 * of the Linux user may stand in for an entry that was missed.
+		 */
+		put_file(seusers, "%confined:group_u:s0\n"
+				  "bob:bob_u:s0\n"
+				  "__default__:default_u:s0\n"
+				  "carol:carol_u:s0\n");
+		run_case(api, "carol", FAULT_SEUSERS_OPEN, NULL, NULL, NULL,
+			 EMFILE, 0);
+		/* Permissions do not stop root. */
+		if (geteuid() != 0)
+			run_case(api, "carol", FAULT_SEUSERS_PERM, NULL, NULL,
+				 NULL, EACCES, 0);
+		run_case(api, "carol", FAULT_NONE, NULL, "carol_u", "s0", 0, 1);
+		run_case(api, "carol", FAULT_SEUSERS_READ, NULL, NULL, NULL,
+			 EIO, 1);
+		/* Even if a group matched: an own entry would override it. */
+		run_case(api, "alice", FAULT_SEUSERS_READ, NULL, NULL, NULL,
+			 EIO, 1);
+		/* An entry for the user before the error is final. */
+		run_case(api, "bob", FAULT_SEUSERS_READ, NULL, "bob_u", "s0", 0,
+			 1);
+
+		/*
+		 * If the error is in the middle of a line, getline() returns
+		 * the part before it: an entry that might be cut short is not
+		 * used, even if it looks complete.
+		 */
+		static const char *const cuts[] = {
+			"__default__:default_u:s0\ncarol:car",
+			"__default__:default_u:s0\ncarol:carol_u",
+			"__default__:default_u:s0\ncarol:carol_u:s0",
+			"__default__:default_u:s0\ncarol:carol_u:s0:c1,c",
+		};
+		for (size_t i = 0; i < sizeof(cuts) / sizeof(cuts[0]); i++) {
+			cut = cuts[i];
+			run_case(api, "carol", FAULT_SEUSERS_CUT, NULL, NULL,
+				 NULL, EIO, 0);
+		}
+		/* Nor is the group of such a line looked up. */
+		cut = "__default__:default_u:s0\n%confined:group_u:s0";
+		run_case(api, "alice", FAULT_SEUSERS_CUT, NULL, NULL, NULL, EIO,
+			 0);
+		/* A complete line before the error is still final. */
+		cut = "carol:carol_u:s0\n__default__:def";
+		run_case(api, "carol", FAULT_SEUSERS_CUT, NULL, "carol_u", "s0",
+			 0, 0);
+
+		/* Running out of memory does not make the entry malformed. */
+		for (oom_at = 0; oom_at < 4; oom_at++)
+			run_case(api, "carol", FAULT_SEUSERS_OOM, NULL, NULL,
+				 NULL, ENOMEM, 1);
+
+		/* Without seusers the Linux user name is used. */
+		assert(unlink(seusers) == 0);
+		run_case(api, "alice", FAULT_NONE, NULL, "alice", NULL, 0, 0);
+		/* ... unless the configuration requires seusers. */
+		run_case(api, "alice", FAULT_SEUSERS_REQUIRED, NULL, NULL, NULL,
+			 ENOENT, 0);
+	}
+
+	assert(rmdir(root) == 0);
+	printf("PASS %u seuser group lookup cases\n", cases);
+	return 0;
+}
-- 
2.56.1

