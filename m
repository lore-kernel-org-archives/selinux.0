Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758319;
	b=sL0WQ7Rc55/3/lZVmftfaFgm//Xx/aMzqbn4++r8AfkHT+eFYtNEItukhsWK/XkLZS2Q
	 JlTrkUfos1OEqJLSj+/Gb8LHN2TpLQnX2xZBQKG1f3A61nQPhBBebZ/KMZ7rX+BaXjre9
	 b+b+4y4j32Y+2ZxqRvphlMlsRKmiHre4sTDELPp+kHyhML8Qz06FcNStJaOYIOeCHMNGa
	 6C8A3Vy4B/X+UTyBHNf4NZH9LNCgB0csMXmQSMSaDZOrYYhtcoRVD5xz3c57RzTFPzU5b
	 0K0knhgxc8WE4AuJET/Egbrn6rwfq/E+LGm6bX1qcQ/G5vCzff7RAf1xQhJ0LTPIucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxp0bNFSotZ+3A2EdoYpJKUH1XJUmJnEP00e2WuQF08=;
	b=RokOGbNIe3Dt1XnrZlYPQQGts2qerYuQTbp0cwZY5wqzbfdyrm4OxOGeKcBOaIweKHF9
	 UyVBeFS3xZQMffCD91QZhsG1PXAurSiM7rNCPrxagIuAia4+Vc9JuiZTR8DlFMVarKol8
	 Nlq9Sf5rSPi/iw9MWPK8VplcH1x3KJXc65lr6o+Cu1qwzc/XrULmDUp9PVrqp10z2p010
	 +lVrRwrMMpznaA9tbP1KphmoFaTuV1gVEvwsPr/OZOeGDqMWdwAQULF/dLOslYc29hzG8
	 uQXM1EuUY8uIbO9LKtKlKclR1igVckDqErKi3XHdwlgmicpRUdiatWnL3RgM++6KaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVr56GLV;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A4D606A681
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A4D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVr56GLV
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9496317b730so23754685a.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758318; x=1797363118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rxp0bNFSotZ+3A2EdoYpJKUH1XJUmJnEP00e2WuQF08=;
        b=FVr56GLVuqrBHcTdjcaikbQcSFdylaz9njkXeR4WJtzRWqasMEGimgJPrraaKaprNP
         awEqlzNoMNJTPP/hN1eIU14rXll3W54HXBu4/cP8WLgiYS6SS08Pifz9bvGhR8zwLqGp
         IoeLO7kRW3lXe9ptEz9pLA+/RSR7v7RG15wt9Y0ZdZcoAUGd6YKAsXpLWkGboZ1ka+zv
         FUCUrk792VqtZJ4sOu8cMA4q+D/FgPeFg3wf5Qnu0WF7GZvnqFblMBUnSCcUjFec+67A
         lUl+vXROBVtUkR4t4h/8Gble+1EObqHpQ1nJsGPjpG7Mvhyv0370Zb2anKOLSq6+vXBb
         ehnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758318; x=1797363118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rxp0bNFSotZ+3A2EdoYpJKUH1XJUmJnEP00e2WuQF08=;
        b=cum/F9UWA3vQyi612pz9vCg8J/aQU2ilqnC9N/ow+UyTExWk4VtHqYvp7gs9C9Avhm
         RY9XYbqrNTA/TyXv6fxAHDimWVt45bS5GPZC9a4maCfyLluxSKaG4hPPvBYr8uKT7wew
         y7pknqt6AVUUfwvYtF48bQD2+bKFXaqoohPGoSUfnjZ7vcFqAUUEBVruQo3z6IHqJfgE
         uaM+xa2btHA4E7FG0Vw9HFKkfxi4TOSz6ks4tsZ3USzVhRePbHFVn39wpRD4UU3Dsd6E
         EY1dr1MSRcH6FX9/Ez+Zu7Zmrpmp+S6JLkRadZ8Mn/YHtaH4sNNLSfu3S7i6WpbGqQFG
         9R0w==
X-Gm-Message-State: APuU4Z+Zx1+yhSwv+PIkY29ywiUWOMoYTzTeMK56P5RevzursSUlHWr+
	Nwr+8pyKOxAjyb7aoLuDPwhRH8Q+I4kISccjgGvS1z+NpLEtvStHY4Z/ptFHFkba
X-Gm-Gg: AZFdTZd9nLS9cXTpmRGiy9c9iUJ1fmmFNs1Ba9MRRPMLg7EC5PYZUJR5WIe9GQDp+/y
	YzHdjGsGsWesbwvUesl8nSTVxmheYfiH9YGatq+Xyw5cMBe2A0nOtiiJpJ2FjyN7w7AEOnPbQVh
	/7TyASrtKoXZ0bTDa8xJkHYeroRlq7FxnPPcmVBOtSm40EBuf7GoBzRyWrHJ3cbeGxfyR3s/OoG
	NR4VuEgEVIftdGyD29ea/DscA7rrGOS6IDxm9svFBZ9WSWvVr2fyKTmXHDe0GXISFjarfNLTuV7
	kd1vP79LsECkQIIQFH+JKux9RSB3FXO5lznDQjrWuOaXwTo7R624WTQbpW+qYB51FNbkLV59jBj
	u1wOIChV2iThLa1hioPzCUJcoXUhAeLbT23a6MxIyTbOUMGkOR3eKPS6KP7AqNlDB50co9IOqz6
	0hku7MgOdUGRWRnX/pju5aojsSGxXGSOwmM9gR/HeelALHIK4DcLW0JaUDuuaOWesS0FAzPwOzg
	IePudUDOPKeBrrKS3ERtKwPRz2J0KLj6J/XaQQMMg0PnUzdnhc/1LcMgA1qE05V3M42KIl6/wsF
	jTnZ2r7mwwVHDrrLwJFBL4DubpmOqOJHivSAqcc3o2wuxi55iF1+OjXF8j0Ht4KPRUZVAh02Geq
	EsB5nQL0joVLdhUafm1OMpIvzgQ/BJfia9lqbtJs1deiYrTVOfq3lgmBxm/EZ1FO3bHFoeH8xXV
	M9lKQ8S41kjjyzDk3Dif/btY+w0Yp4v/SumnLDDl6cKq37vg==
X-Received: by 2002:a05:620a:a187:20b0:949:744e:12f2 with SMTP id af79cd13be357-94ac2d3d423mr78640785a.22.1796758317965;
        Tue, 08 Dec 2026 11:31:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289e3sm800285a.24.2026.12.08.11.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:31:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/3] sandbox/seunshare: give the caller access to the runtime tmpdir with a POSIX ACL entry for its UID instead of through the caller's group
Date: Tue,  8 Dec 2026 14:31:42 -0500
Message-ID: <20261208193142.31302-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208193142.31302-1-stephen.smalley.work@gmail.com>
References: <20261208193142.31302-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-HP7U97FJ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.c | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 8d337916..a1ffa670 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -12,11 +12,15 @@
 #include <sys/types.h>
 #include <sys/wait.h>
 #include <sys/syscall.h>
+#include <sys/xattr.h>
 #include <syslog.h>
 #include <sys/mount.h>
 #ifdef __NR_openat2
 #include <linux/openat2.h>
 #endif
+#include <linux/posix_acl.h>
+#include <linux/posix_acl_xattr.h>
+#include <endian.h>
 #include <pwd.h>
 #include <sched.h>
 #include <string.h>
@@ -736,6 +740,22 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 	struct stat tmp_st;
 	char *con = NULL;
 	bool created = false;
+	/* u::rwx,u:<caller>:rwx,g::---,m::rwx,o::--- */
+	const __le16 rwx = htole16(ACL_READ | ACL_WRITE | ACL_EXECUTE);
+	const __le32 no_id = htole32(ACL_UNDEFINED_ID);
+	const struct {
+		struct posix_acl_xattr_header hdr;
+		struct posix_acl_xattr_entry ent[5];
+	} acl = {
+		.hdr = { htole32(POSIX_ACL_XATTR_VERSION) },
+		.ent = {
+			{ htole16(ACL_USER_OBJ), rwx, no_id },
+			{ htole16(ACL_USER), rwx, htole32(pwd->pw_uid) },
+			{ htole16(ACL_GROUP_OBJ), htole16(0), no_id },
+			{ htole16(ACL_MASK), rwx, no_id },
+			{ htole16(ACL_OTHER), htole16(0), no_id },
+		},
+	};
 
 	/* get selinux context of source directory */
 	if (execcon) {
@@ -784,7 +804,23 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 	if (check_owner_gid(getgid(), tmpdir, out_st) < 0)
 		goto err;
 
-	/* change permissions of the temporary directory */
+	/*
+	 * Give the calling user access through an ACL entry for its UID
+	 * rather than through the group, which may have other members who
+	 * must not be able to read or populate the sandbox /tmp. Fail if
+	 * /tmp does not support ACLs instead of falling back to the group.
+	 */
+	if (fsetxattr(fd_t, "system.posix_acl_access", &acl, sizeof(acl), 0) ==
+	    -1) {
+		fprintf(stderr, _("Unable to set ACL on %s: %s\n"), tmpdir,
+			strerror(errno));
+		goto err;
+	}
+
+	/*
+	 * change permissions of the temporary directory; now that it has
+	 * an ACL, the group bits are the ACL mask, not the group's access
+	 */
 	if (fchmod(fd_t, 01770) == -1) {
 		fprintf(stderr, _("Unable to change mode on %s: %s\n"), tmpdir,
 			strerror(errno));
-- 
2.56.1

