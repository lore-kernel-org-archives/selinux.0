Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758267;
	b=A3NuoSQlJcSqftWjcbnFvN5YYD8oIxWOq6H0rCLxE2/ismqE+97424IIG3IizKi5eV7M
	 84yXMlJ0vytDEs2yDggIidypQUtRt4GBiiLJF4SKsvGdNAnjC7/c5joVZQjjxpuNC+ax9
	 L4K67NQedbLfVYo09pFrjk303u+uHRi5cjSZudMcA/uV0ynCywpFkZ3cJIAhwHokb7m6b
	 80JkdeIOz1jK77lKz3tPPJ139SGZ9g0MIXXWNiW67Hw9d8HzYBpH7EcgVdaIPI7OpwvWr
	 1sCkuScG3oCsLZZKK8NZ2+alvsMJzfEYgjl8Ph7+ZFUQuRUFlhv2mHHuYSiAEoVp4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iXT1J7Nv9+YU1HQCgVW5pxDMkoNCZcUsGPJEll7wOxk=;
	b=DCRLTijPNrPL9lqqgmS+aySa4iHg2c8W9tbRX1wdRjW6EzDDYJzpeNa2xPTab65YsQp8
	 FNvYCpogDUJ6N6byddzi498tV4ZHgOYECF8fvZqwrNjy2L3/ibXe/wNn9EJ0tvBz1yGBc
	 aL1bpASgzE8Ll3tMMsRPH+KeV2eSqU7fjlfNNBqQBcAmxSc0Jnd9OpQ8Fs7GLiNHOuxeH
	 WMBvTmN9ANRteLDmLK+oZ3oAhj8O1FiapDgJEKqclfZMvdL0Ckp7Ze6ZVa6+JdwW7c2yD
	 N7udIM/ompJCcFfYMYQuFiyDvCnie/ek5eKlOvymxajDTpZjgWTXm1SZ19CORpKDBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGpvBoKo;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9DF606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGpvBoKo
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f2f2edb19so23250785a.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758266; x=1797363066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXT1J7Nv9+YU1HQCgVW5pxDMkoNCZcUsGPJEll7wOxk=;
        b=sGpvBoKoZAVx2eU0qh1qpxsLy5/Bb1L4WfpgFEPPnN6AU0SHgRohzFLHFu/t6eSU0p
         hu2g46U9JN11U7Dy/iG8LpIMLerkoD3LQ+T09bSFDyV9mLsSIJWQtFjMRc7A8wyN45Ul
         nI/OpNhjHpTeMZIBSAbzeALsROa4SnFTTDpkjbbfojd0wiXBk4EEwc4AaTLYMz+QVJ/T
         44Sdouyt283AD2ppnh52334VWTFGc4CQEOSR7E8PlEzUQyIX7SqOaq9Y8CbaudCBuW0U
         hmHcdlMQw8xHUE/y+SyAnsAZBdZUyXMnbrF+tSbtE2rXVVDpIe88Nj4zszzEGXMjRZFA
         ta2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758266; x=1797363066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXT1J7Nv9+YU1HQCgVW5pxDMkoNCZcUsGPJEll7wOxk=;
        b=jijCY+Be9XEZKDwKSOhqbJQLtuWprR9XkKHC91nxx38ewM+XAEtjgoFmwy8YxEm6Pc
         zSSOvb21gZmRVxp6KvuuSVVRqIzH0zpcLqeMQ2XqPWcJ8AEHONE8jAh6+Je/z5mrARfP
         4UfjpwjwMkSP4m3hvBwL+3pvc5/wrspGz2vGGcLNhgQfWISpyhHGlCuv8JCVOFfszXxh
         8zLaVvDatE4fRTMF1sSDrJgGlP1TFs1PqXRih6m9oAF6baETUbYrx5apvm5mE360BEBZ
         IbP3Ksc90DAiaSEIKejO0HSPvc/BrNiJ6BL70Oi3VgAnL2HPlWW35NJDx8E56LB7tE/L
         E6LQ==
X-Gm-Message-State: APuU4Z98tf7JZ9bdzZSPXdgAcZbk3OAFNNF6NKn7d6VS6njGtZqbF+nQ
	p3iTTrcCMyFx9/QpSP/+qRqyD9m0mWkpJq7wHzjlXTylgs1KEyxw7jy80kWp/1bD
X-Gm-Gg: AZFdTZfdnu+MeGjRFe0aoUjgYAYCqSaHh3EKngkt04BZx+hrLC2ypHmaHcUDyCepqTM
	xS8sjZWSJ0ar3DyNk5MWMsSjqnWVRSJ+mxRfkU5w/Z/lnZMEu+lI2jsyW+8T73bWwdj3ve1q3vm
	QGiQ47fT3JA1wPWwDaoqKsrzd9kn5FsMC+Ppmk39nm/Bx8O9/TDillGOBhdkQ8hU6IXoSkeWWCd
	MpQv/5GPyaIiwXRfHoptx4C648joO/XjU59eqSCJkY6rlJt2yNwmnlVQxcHAeihKGI+X44GKTVF
	msxGL4ih7IEFR1/ve0OWfrL/HOxqFVPDmmGzqsOTFGvcnBnAy5lrVGS/h5ILRhREgFrp4nkHGka
	aGrekUohALY067aV/ZpjQTWreS0kqM5sT4DSi2W0E1lsxT862gFQvBNSkcnpNwnHTtweXTGcUqe
	gJbi5qWU6s+Pr4eFm8T6zzSNsGeFQ51d8ZR2Nh2QbIBo6GmlfdR1ZnfnqrgD0WbAPqGTeU25HBw
	ImJMAVp1YCwQ/shBur2yonfimWMfATIPQwVdWTQ5r1wOCE1FKolBH2k0osBZ9c/wLj8wAVafo/X
	afYitPdY0r2zYq1dv8id9SGP70oNlTezpOCCtOlre9Z8t7CD++FAXbEee8Sr9HypqAwOcxL4yYg
	uDIIlUJACDpdra7PzlO+CHljXfg0NjEYEe2WrfYj1o4GOhsKOql77wUguviSbw0t/6wSgRgVyw0
	++BVU0zWzAfE0ZRzGWvVYIR+xFjWrFWKN5qP0qydhORl1v5Q==
X-Received: by 2002:a05:620a:4487:b0:93e:c12c:43fa with SMTP id af79cd13be357-94ac2eb6cd1mr97244285a.71.1796758266202;
        Tue, 08 Dec 2026 11:31:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebe5dsm972485a.7.2026.12.08.11.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:31:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] newrole: send the failed USER_ROLE_CHANGE audit record before writing the error message to the caller's stderr
Date: Tue,  8 Dec 2026 14:30:51 -0500
Message-ID: <20261208193052.31243-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Reference: ANT-2026-D7LPHEWP
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index 5f5d7ccc..acfc25d5 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -980,8 +980,13 @@ static int parse_command_line_arguments(int argc, char **argv, char *ttyn,
 	if (role_s && !type_s) {
 		/* get_default_type() returns malloc'd memory */
 		if (get_default_type(role_s, &type_ptr)) {
-			fprintf(stderr, _("Couldn't get default type.\n"));
+			/*
+			 * Audit before reporting: stderr belongs to the
+			 * caller, who can make the write block or raise
+			 * SIGPIPE.
+			 */
 			send_audit_message(0, old_context, new_con, ttyn);
+			fprintf(stderr, _("Couldn't get default type.\n"));
 			return -1;
 		}
 		type_s = type_ptr;
@@ -1032,8 +1037,9 @@ static int parse_command_line_arguments(int argc, char **argv, char *ttyn,
 	}
 
 	if (security_check_context(new_con) < 0) {
-		fprintf(stderr, _("%s is not a valid context\n"), new_con);
+		/* As above, audit before writing to the caller's stderr. */
 		send_audit_message(0, old_context, new_con, ttyn);
+		fprintf(stderr, _("%s is not a valid context\n"), new_con);
 		goto err_free;
 	}
 
@@ -1268,9 +1274,13 @@ int main(int argc, char *argv[])
 	if (!authenticate_via_shadow_passwd(pw.pw_name))
 #endif
 	{
+		/*
+		 * Audit before reporting: stderr belongs to the caller, who
+		 * can make the write block or raise SIGPIPE.
+		 */
+		send_audit_message(0, old_context, new_context, ttyn);
 		fprintf(stderr, _("newrole: incorrect password for %s\n"),
 			pw.pw_name);
-		send_audit_message(0, old_context, new_context, ttyn);
 		goto err_close_pam;
 	}
 
-- 
2.56.1

