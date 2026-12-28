Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492033;
	b=WO8C8qSqGSt5FKDkUWQBNCM3do3WHa6oca5g4xo/ypvcgymb9pXm9v5b1Jodjoa7TTqS
	 L0wYW8QOQzZPSTVdNXc+EAZLTBJF6UCrv9YXV3oaup0+OmnCz+6SZRMVqcJK4HfgtOicC
	 z9xBXaeTZtQoovXEJJkCNaIyZQO0vVgfc5TkOUxDj7L1deTjVjExcY6Q8DOySvDBzlvYE
	 dWM/lSrQzpzVo4uhg4Px8STEM04m1/4FDbBKNcZYpOsXdq0T5FkbqoGfSw6Wc28jUcnHQ
	 Fymrnrf8q7/eth+gm5UzRT+8XXi4hJMxDJGTzmqhRJE4LgWyAcNy3cxAhtJQqJvgjEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mKnThBmLsjGUs4NwLa8jfn7WTJNGFoqioHqim1GU2Bs=;
	b=UIAVrJoISyIIafU5/UJX7zyza40u3xKrQEEN1wNmB0yNouWycQsz2FxT4rQp3aWjs46n
	 K2tYZDTe4kzDSTEobPZEkjizK6/bGyeKjgjf0YaaiaDAjQXVFmfm/ICZ7M0F9s010iWG4
	 IkQ6nTEnU/B2c2PkYZs2P0kLdZjcVtJKvFv9xABR+X5PIxHn7391HRqEwHrTlw3+MRcO3
	 JHujZ+hPtx5Zc45/ikn1g6/mFk2qOeWmURD72/f/GUdb8q8va0M28x7HJP2l+O7wFS6ZK
	 V6dfHOI4KTd9rt0+1dGUpHB0ah1Ao/EjwDCVu1XmEgACpWZOtzP88MrP1L+HgBr981w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpM7Brsj;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B23606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B23606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpM7Brsj
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-951589aea94so579365185a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492032; x=1799096832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mKnThBmLsjGUs4NwLa8jfn7WTJNGFoqioHqim1GU2Bs=;
        b=LpM7Brsjom04BPXp1Rx3h1K9CMema+K531E1gffHbxHvMC9XVaq9uioOsfOVU+7I9H
         Wlt97oNgZfTCfcaR8xoWPWl2ZXnoGCGDyDdkkmPcMH5nRpt10k5kfGpq+EDIiBznYDOY
         TiLueZt0SsRpADcmPlpXrEqE/7NixpZZXfjsiqbUZo3ITFuyJFz5dR2cmPApFo9AVyuj
         ZNDPz5znhOIdY8QiPDUyoyeIqR5fxj7R/zJ4jq01a+HAKQoyEDtfUEy0uUbT57DSLMAC
         d+fDUVW+CFdUj6rfwLtwI9Ah8hUtvl1HywN1XjuLaqk3r5K2UP6qqQCdh7yHW1dFazRJ
         uCBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492032; x=1799096832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKnThBmLsjGUs4NwLa8jfn7WTJNGFoqioHqim1GU2Bs=;
        b=sm1S3d4RSZT03GOeQ8k9Y5HzWduvwGNe1+U+qF4yFPag4uJGXl16hc8Rw6FFJVP7e8
         6QWfTBYk6OwWpk1tuI4UDIaydAhdAriZCv/lpGm4msXrCxYxbBoERr/N1wS82/1+mUzW
         +/fmlhafmosU+CEPOLd+tlol7tR2H7APW4ECvCutPWCLINAwJhFooKPJTytZKxDGl6On
         hR7JJFnRuvFrQxJ0QaSGeYNA1YH48wke/a/yIMDXt31+KAaWuJwBuxkSSa9pdeOCCd2a
         GZpWEupVgHHcybTNwNkv1stHtBMdcPS5eT1zFUWGBKMHAL03MvLnQtaaz+7edq3Hdc6a
         m0DQ==
X-Gm-Message-State: AB4q+uHUO8YUlQ+Y+gbX7+tfkhmM39JULoL2ODW9+x2Re96F+qWYqDhg
	ME6hASYC5cvmcv1JjeSDnahBlDgA8zQqViVhkjlr9vrlJ7dIvNzZQN4waB6eMcTw
X-Gm-Gg: AZFdTZfUcXQ75VFYq6T6b66XflgUMG1TYtT5m++a6kYP77M8rX7arXVxusoFbMreZl2
	Fxyb/+pcFMykhzIAsb+NzNrwcEoDxZjKlPp6Sd85XDJm9JK8B+2Fwr89RjqnHX4xXO9barbecpF
	Uht9vxrIDGU49P5C2dxfBnyWTpCdVvXmpAu90+y6W/OhK7LEpP0W1YvSNYwIroY5cCLWVyRKc2G
	AxShM/AUdoayq/3KQ+PJtxvqRX2rlyO75DzXQkDRf4vGJw+KjW2WhOF/3CeDohbfLIdq2RWqb6z
	3XnRaKGh+E/hKGAGQs4JB4XVY2+FXxC/UjvwqFxDYTXcbbnmBJTDVxk8c8PRSEHaUqZ6nOC11Bj
	gAk8rPknY8n2B7vFaBAJewCk9ijkPFITi4LQ5U5qR7CpGsQKj9oiD4ME3GJcFjAJ/5EQ8Zv0TpL
	OsLbSV+IgxFlVgYXKZpf+IHib7X5wkeB7bpIuPzIpbPY/WnhH1iHII5fjDdIc3FIUhe6mHwX2Zd
	ErqEW5HjyNVVnaYER8ZSaDD2YqbtJxfnDC4wSGuL10JgjkgBeqxJx59ACaJBy8PFK1NiFk8zGcR
	tMmkVWeZzROyv0itpza1IzptBfubdrU/YX6zIOFbn13E9x6+aUfG4tKEqIA/KKAlhqyz2sGlcxr
	X4HsqomWlJKEBHHFzyY/TY3SY5mEkM3aGPSo3MmEa+VMy6d/H2acEvMQrKzWGXhSdLVYWQ1mUq0
	pY2lQOGx7pFMw4v3ydNId/LbiOdUDUhYElLMpJ6m7lgDY33qiPb5eYcG8w6v3yfIgzsQg4
X-Received: by 2002:a05:620a:2683:b0:958:3e06:daf with SMTP id af79cd13be357-9583e061090mr3128296685a.36.1798492031564;
        Mon, 28 Dec 2026 13:07:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:11 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 003/423] libselinux: match login names against user entries of seusers only
Date: Mon, 28 Dec 2026 15:59:14 -0500
Message-ID: <20261228210648.3758819-3-stephen.smalley.work@gmail.com>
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

An entry of seusers is for a Linux user, for a group ("%group") or the
default ("__default__").  getseuserbyname() compared the name it was
asked about with the name of every entry before looking at the kind of
the entry.  A Linux user whose name is spelled like a group entry, such
as an account called "%sysops" in an LDAP or AD directory, therefore
matched the entry for the group sysops: check_group() was not called,
and the user got the SELinux user and range meant for the members of
that group without being one.  Likewise a user called "__default__" got
the default entry even when one of its groups had an entry.
getseuser(), which pam_selinux calls, ends in the same lookup when it
finds no logins/<user> file.

Compare the name with the entries for users only.  A group entry is
then only selected by membership and the default entry only when
nothing else matched, whatever the name of the user is.  A user with
such a name is still mapped, through its groups or by default, but
cannot have an entry of its own.

getseuserbyname("%group") no longer returns the entry for the group,
unless there is a user of that name who is a member of it.  Nothing in
this repository looks up a group entry that way.

Reference: ANT-2026-MALIH4LB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/getseuserbyname.3       |  7 +++-
 libselinux/man/man5/seusers.5               |  2 ++
 libselinux/src/seusers.c                    |  5 ++-
 libselinux/tests/test_seuser_group_lookup.c | 40 +++++++++++++++++++--
 4 files changed, 49 insertions(+), 5 deletions(-)

diff --git a/libselinux/man/man3/getseuserbyname.3 b/libselinux/man/man3/getseuserbyname.3
index 52e225bea153..5b1cc89e6875 100644
--- a/libselinux/man/man3/getseuserbyname.3
+++ b/libselinux/man/man3/getseuserbyname.3
@@ -49,7 +49,12 @@ the function always fails.  If reading the file fails, the function fails
 unless the entry for the Linux user was read before the error.
 
 An entry for the Linux user itself takes precedence over the entries for
-groups, and these over the default entry.  If the file has an entry for a group
+groups, and these over the default entry.  A group entry is only selected by
+membership of the group and the default entry only when no other entry
+matches: a Linux username that is spelled like the name of one of these
+entries, such as
+.BR %staff " or " __default__ ,
+does not select it.  If the file has an entry for a group
 and the user or group database cannot be read, so that it is not known whether
 the user is a member, the function fails instead of using the default entry,
 unless there is an entry for the user itself or a group listed before matches.
diff --git a/libselinux/man/man5/seusers.5 b/libselinux/man/man5/seusers.5
index 7fb341cad107..40fc7e511af3 100644
--- a/libselinux/man/man5/seusers.5
+++ b/libselinux/man/man5/seusers.5
@@ -33,6 +33,8 @@ Where:
 \fRThe  GNU/Linux user id, or if preceded by the percentage (\fB%\fR) symbol, then a GNU/Linux group id.
 .br
 An optional entry set to \fB__default__\fR can be provided as a fall back if required.
+.br
+A GNU/Linux user whose name begins with \fB%\fR or is \fB__default__\fR cannot have an entry of its own: these entries are never matched against the name of the user.
 .RE
 .I seuser_id
 .RS
diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index 493c7e6033f5..9a70c094230b 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -292,7 +292,10 @@ int getseuserbyname(const char *name, char **r_seuser, char **r_level)
 			break;
 		}
 
-		if (!strcmp(username, name))
+		/* Only an entry for a user is matched by name: a group entry
+		   is selected by membership, the default as the last resort. */
+		if (username[0] != '%' && strcmp(username, "__default__") &&
+		    !strcmp(username, name))
 			break;
 
 		/* Once a group lookup has failed, membership of the groups
diff --git a/libselinux/tests/test_seuser_group_lookup.c b/libselinux/tests/test_seuser_group_lookup.c
index defdf568329b..e23471086d60 100644
--- a/libselinux/tests/test_seuser_group_lookup.c
+++ b/libselinux/tests/test_seuser_group_lookup.c
@@ -124,10 +124,19 @@ int __wrap_getpwnam_r(const char *name, struct passwd *pwd, char *buf,
 		}
 		assert(buflen == 2 * first_buflen);
 	}
-	if (strcmp(name, "alice") && strcmp(name, "bob"))
-		return 0;
+	/*
+	 * %confined is not in the group confined. %staff and __default__ are,
+	 * as it is their primary group, and %staff is not in the group staff.
+	 */
 	memset(pwd, 0, sizeof(*pwd));
-	pwd->pw_gid = strcmp(name, "alice") ? GID_OTHER : GID_STAFF;
+	if (!strcmp(name, "alice"))
+		pwd->pw_gid = GID_STAFF;
+	else if (!strcmp(name, "bob") || !strcmp(name, "%confined"))
+		pwd->pw_gid = GID_OTHER;
+	else if (!strcmp(name, "%staff") || !strcmp(name, "__default__"))
+		pwd->pw_gid = GID_CONFINED;
+	else
+		return 0;
 	*result = pwd;
 	return 0;
 }
@@ -499,6 +508,31 @@ int main(void)
 		run_case(api, "alice", FAULT_GRNAM_RETRY, "confined", "group_u",
 			 "s0", 0, 2);
 
+		/*
+		 * A user whose name is spelled like a group entry is not a
+		 * member for that, and one named like the default entry is
+		 * still mapped by its group. It makes no difference whether
+		 * there is such a user.
+		 */
+		run_case(api, "%confined", FAULT_NONE, NULL, "default_u",
+			 "s0-s0:c0.c1023", 0, 1);
+		run_case(api, "__default__", FAULT_NONE, NULL, "group_u", "s0",
+			 0, 1);
+		run_case(api, "%other", FAULT_NONE, NULL, "default_u",
+			 "s0-s0:c0.c1023", 0, 1);
+		put_file(seusers, "%other:other_u:s0\n"
+				  "%staff:staff_u:s0\n"
+				  "%confined:group_u:s0\n"
+				  "__default__:default_u:s0\n");
+		run_case(api, "%other", FAULT_NONE, NULL, "default_u", "s0", 0,
+			 3);
+		run_case(api, "%staff", FAULT_NONE, NULL, "group_u", "s0", 0,
+			 3);
+		put_file(seusers, "%confined:group_u:s0\n");
+		run_case(api, "%confined", FAULT_NONE, NULL, "%confined", NULL,
+			 0, 1);
+		put_file(seusers, group_first);
+
 		/* Membership unknown: fail, whoever is asked about. */
 		run_case(api, "alice", FAULT_GRNAM, "confined", NULL, NULL,
 			 EMFILE, 1);
-- 
2.56.1

