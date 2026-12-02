Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217976;
	b=ITv1e01SfWtMes2r8snmiUcRs24KqJINMPvu7S3BH84h+CrM+D/OTXv47L2ihRFjHmqg
	 R4yuGJuNf+KIPguGbFZewx7XFGntDKJOAMjyZ0QBx9drJp7ggbcGEy+iQu3HFGYXkTn18
	 wq+szMdbz3Tj+4U5FNAEmkoHtFt+QZ6utpBqXr95MdtiOzkgT/xhr3lUT9vhzrkfL1Zbv
	 Wa9yKcfBv8oFoYzdjwri3nbZkU9Guq+NppagCh45mtA0xQTO4yRa3Nnbb7QCjR7fzdAGM
	 NA0MAyx2dOprEvra1sqDKSR5LJ9fYC+pKMELDxAzwVWZzo/VglvovmmOiaRRV1BExdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vrHre5UjbxAyrcg4sF7v0FaqlJ0jQRznA900fTPhsTY=;
	b=MajjhUWE7D4E0sTAvhtj4p+vF/Tn0tDhvGo+pXMXP8uT0rCLYQqGXhPi6yUo0Nd7s9u0
	 BhneaG9WNjRwxBALJG3mUH4OdTUmHm4HbGIwZA+D9Y6bOJ4wRFadv1voxO3Bbd3OkktxO
	 Wq3737azBsl92wzPujZlGNuLfxSznKswJ8P90m9vnSD2BTICaV3HHez7cF4Tbd/ATvHV6
	 n4bKO6zxOLN3hFzEeJQ3JwjMPfOdO5UWufW+F/X/HZYf1AwCikEaakGJHTMJj3BDhI2ko
	 SMaeWax3YBtISOjfrC+K0WX95avn/VkTORcVHgj51N9+gGFZu1OJdX8jhon9eTPPWbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt4XRWb6;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF37606A31A
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt4XRWb6
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949dcf80821so931135485a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217975; x=1796822775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrHre5UjbxAyrcg4sF7v0FaqlJ0jQRznA900fTPhsTY=;
        b=Qt4XRWb6ZEuYnW20XhB7DG6/Xf3WLDlpM1mhGYm7rvT8c+EqYCQMDX+5H4apE1myw8
         YuZAsjjpSVUpSOKzgB9URRyEXEDfmSjQC27n/IJjku9xKcQ/BqS0PXyVOTDuFQD3kmFh
         P5PID9x0SDDps/QAJ6szVFEXDxwCBoj71rwjVoRKjesRUkCwupOGrOG6qUxh7HMV8/EP
         SMh+S0uhRD5rKsRzd98XzGczAMEHR9rC6+ghY4k0me/MNPH2CEo9dWt8ZOCOTlhNCX1K
         5fRtb53He9CpQUfue7Rb+dZd6jKDbVCoHerlAyzN0nb5Ih7zEnv0cFvGwueYeafYCrp5
         +3UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217975; x=1796822775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrHre5UjbxAyrcg4sF7v0FaqlJ0jQRznA900fTPhsTY=;
        b=wDt1w+p7Jx79Rw5EnkPKypbaPwpZg+NDjb+4Zn13ZuuMUewXT2DE5MvEeL3n8rAsZN
         orxt/H9P+cUGUrNAaaxcfJDy9fiy+PCjLnEE+QDRYngAwWj5MTkc+4dTMQtNv9JawL1C
         kijdLDD0OAujTqH+XFSZMQuSRnprD1m2OR4Gx3+DSTp8i5w35KSdhPYGR0pzcsdnKZ8j
         yUrJoeigpw+eCfYVLSwJGho7kl02oUbhMTZuXB/I0mYZyH8YmBktEhhX03cS8A7JHQd5
         yP0NwufWOsqZL/Ki6zHltLtHxASGU7wiGXEN0dJ+LUgHesR0TGTrJxg4unpxBdNgEsN9
         AW3A==
X-Gm-Message-State: APuU4Z+fQuPTzVlo5/nzR7JZ71hbZjcdXGnq5oVQLlwhpuQlkA8t5I7g
	bGBo09ulVSzS7oDL4xEjphC+4viKz5xfby+rcZTt7NcfF0zHddhSYZAzOR9ZTB8V
X-Gm-Gg: AZFdTZf1XVvVic9ZLwY5cupSqTXOVjZnc4Hy54K2km8ioRy59bDQfDiQ160Yf2KlPDM
	kscGzJJejjo546Pl6ZmaOr149xC6VTXubN42kujH6/pXJUwojxogqStqcjgxkp/iXCyeL5usZI/
	+5FgAO3lqtaO61ra3w8pCGa5o8Ta/fd3DRzPI5yhxW++JcD9Ot7xNczqkpKw5ecSBj5Aqmi3IMi
	lOh7I7/pGznuOI4sADqb6eUlZXDm2kO0kaPvfb4WddOoHzjndC1FrtU3SISMXR6ZYA3u0BncLhB
	q5XrcXyZy4Tjgulc9D/bP4LzO6iBRChLo4u9a0BktUtfkQCyNV3wqOJ8RQ88yhWizDwpeCs1Qw/
	TgE8Z7cblrn9hbOu3Py3pdVzycaUv6T3Ra9fLSLEwO2oEwOF+Dxqahgv2tdSGd3ge2XNkqm0kDQ
	XWQMSWOjyg4n/FSSA6SlAev8bzczQs81mMFchzABRq0bmbvq9s+VyE6tsh5QPZeZL4EdsWC0NCe
	MU+ic/yOwk1S0aHWhn8DWeLv5K1Uj6rKmgUninubeKbxkLZCXmplreOqMJNY2HOMo5vVkK8b8ke
	qIw0/S3w5inYa5yBAKN2ZNv5JQ6Ekw/fjTVTzV25CQ58y0gwsA9MJR1G97nv34KbbYyboYgZk+J
	sdeG1kiD2xGHxHjnzhfpPaSakcmSKhwe6s6lU+uFY6aHm7L7fLHHjCOxA/jrkgq5l+6jk8OnG/c
	5XjdXZ1n09g0cAQw3vmGZpVTvimPqppaSs9UkmNvQFwroPZw==
X-Received: by 2002:a05:620a:1722:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-949ba81a0c3mr7394994085a.6.1796217974819;
        Wed, 02 Dec 2026 05:26:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 03/19] policycoreutils: make non-PAM newrole and run_init drop setuid right after reading shadow
Date: Wed,  2 Dec 2026 08:25:32 -0500
Message-ID: <20261202132549.117317-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Make the non-PAM newrole and run_init programs drop setuid right after
reading the shadow file.

Reference: ANT-2026-GUVFEIIZ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.c   | 13 +++++++++++++
 policycoreutils/run_init/run_init.c | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index fdf8ee1d..a2280baa 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -391,6 +391,19 @@ static int authenticate_via_shadow_passwd(const char *uname)
 	setspent();
 	p_shadow_line = getspnam(uname);
 	endspent();
+
+	/*
+	 * Reading the shadow passwd file is the only reason for a non-PAM
+	 * newrole to be setuid (or setgid).  Give that identity up for good
+	 * as soon as the entry has been read, so that neither the rest of
+	 * newrole nor the shell it executes runs with it.
+	 */
+	if (setresgid(getgid(), getgid(), getgid()) ||
+	    setresuid(getuid(), getuid(), getuid())) {
+		fprintf(stderr, _("Error changing uid, aborting.\n"));
+		return 0;
+	}
+
 	if (!(p_shadow_line)) {
 		fprintf(stderr, _("Cannot find your entry in the shadow "
 				  "passwd file.\n"));
diff --git a/policycoreutils/run_init/run_init.c b/policycoreutils/run_init/run_init.c
index 6c427dc5..3fdf4bfa 100644
--- a/policycoreutils/run_init/run_init.c
+++ b/policycoreutils/run_init/run_init.c
@@ -195,6 +195,19 @@ static int authenticate_via_shadow_passwd(const struct passwd *p_passwd_line)
 	setspent(); /* Begin access to the shadow passwd file. */
 	p_shadow_line = getspnam(p_passwd_line->pw_name);
 	endspent(); /* End access to the shadow passwd file. */
+
+	/*
+	 * Reading the shadow passwd file is the only reason for a non-PAM
+	 * run_init to be setuid (or setgid).  Give that identity up for good
+	 * as soon as the entry has been read, so that the command is not run
+	 * with it.
+	 */
+	if (setresgid(getgid(), getgid(), getgid()) ||
+	    setresuid(getuid(), getuid(), getuid())) {
+		fprintf(stderr, _("Error changing uid, aborting.\n"));
+		exit(-1);
+	}
+
 	if (!(p_shadow_line)) {
 		fprintf(stderr,
 			_("Cannot find your entry in the shadow passwd file.\n"));
-- 
2.56.1

