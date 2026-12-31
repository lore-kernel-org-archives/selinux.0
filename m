Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743629;
	b=4GFi1eT590nCYpKvwGuRubzDSTtPVcPs8KD6GUt1ZNdGjG1JllIQihGbfj0efWC2O1Wq
	 sdxw+Fz5GkUIKo/FcdKs4xJhqG7UcoIbApk5wXvGUtgKP0ttMtsCTT/soPNO20VS37xEj
	 swCyvweyCmG9OmRfcX0J6j04x2QSGFk5+TlGeWUJttA2VC6R+edNcw0NDd9fZMp/RmOu5
	 JnWazOur21CgxPkvobHso4hQvnsLWsiK00G5VGFiG1RCA9o5caJmCsb/JjcFtyhwbSFRZ
	 8u8hUBGtBmqkAVxxRXPu5k4VOC2+KWliqxiTpCCOiDQVvgZHhMPdUaoBlATm6ox/nSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
	b=tZyRnslIxCrn/SPa1iw+re27UJH87kH8rw/d2Wg+nLhEKwdB8qxKHZMucckfWl7A4zPm
	 q3SrN/chtkVfBbkyp05ab/5SNZ87Tw77Brtadt3jnnXS8EuxeJTJLCxpxykEcuMa92vo2
	 WEm9tUstjsTCf7Fi4t/xA0Eg7Fexho3abOgXgzQRrg4s3ZkCM0dhljqW40fDJOT2s2NYD
	 9334iesIKkiib15ZgecU3Voo+kQ9JFjCMnL/gAcAWImcmYKE/epGjWa1JksOdvKgN7CbV
	 kuBBE1lB09VP9kZ2T6UyMgk+SAdWlk+QEWhWrPYkz+KnbBjj6JQPKBs3z/DimY3Sqtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA6E606A685
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 19:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA6E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so5019259eaf.2
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 11:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743628; x=1799348428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=ewsS2NgDm9Abvcq+0UDzzgHvwiMrrAYQRcaLZeKQH7gQzFDfEX+VHznMVPA77L4d2y
         PIXa0zzqoBFICL6TCM+cv/2d2JaJOmFDYEvt1UrboeM7GHHe+zd2tGJYk+JU3Y/Wij+y
         D5nUSCELBQF0kBy7wp6GLAA7jhqny3/8BcUd20DcR+GZnZjZpb1bGnJ1RBja+3on4bqN
         S3neXLZorlu/pDEMHvKhmaUkkvSFjyBQw90kE+QzMZSMh++AfIdC8ZfK5au8G2kw8bOV
         oqQkA4GzOdcy0S1sJh9yDe/L6nCWuH4WK32WZigZNtc51w5YFPRJcxhe9nvxWS/YNZTa
         pa6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743628; x=1799348428;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=yS5VAVSBbIApqK4h3O1hrwi37vEJgrvjwo6SqNvKfaRzDWSlGxPd33hTnMJn911pFc
         4Pyk5OUYBAf4c8dNor01ZuPF4hSLc4k361/G4EgJ277g4MPrcRwMuCkcKsHTFHH43s+q
         LDdiZmplPj35P5eLxZgHYUBQGFhxstl4UTrKVeEd3gNRnWOhtSYizAomrpIGLs18iat5
         YpnasZCS6CEIQa1pzetQ9Rs1umKMnIf8CNxyWsVKb6WCSfJdkBo7ACb9v7ggsxR/4749
         /YqSdeuy034ZVS9B2XhR3p/FcYORy9Pf/VBrWfNZUINJdQIldmwMcVK2iYOaqil0IqWk
         LlsQ==
X-Forwarded-Encrypted: i=1; AL+hErFnsO4HIJbIC8GpiPL1X4haYC0f00GFavg8jtV6Gg2csWbJ5PVM19425BjpOElgOR0hh2Uf7abs@vger.kernel.org
X-Gm-Message-State: AB4q+uGhlc2Uw83zDnRFiiWr4d8e9b6gZGAHos9U1cXk0QgGzk/Gw6Y0
	hzSNNQHwCTemLGlX8t19B9psE77mQ4a2WCdVHoBW4FC3rwrRrIRxROHs
X-Gm-Gg: AZFdTZf0w68i4pt1l6LOiommzq4WHgHpfgD9XVaSDGMU0vWOK1n81gUgCE3pmcFOC6C
	/ZWkHZlSY4IlOfkzZSBe4iB6YNPMrrDqY/lIVKFyZdr8OXTGw1/3t0gjsIcU7ikcbFp3qNrSAaC
	LzITSzdfo9JHRsWy/UAz6tkWwVHgzF+qSAsCpbBSdJkqLuGg52wsc9pf7y9V9wOpQMykFw6AwiO
	8fXhJPFOtn5JNQYUvGKGeYvRurjV4FamepZH0MR2riDaVIHObd0BiuHQSS1L6m69ThWFO9/073F
	QD83Acns+avpVICKolLx4V7KWTcEURW1I6/AMvl1GtJDxkvyqalJpXhjUnEi1Hy8oEw40dAPyvP
	WLK3WJkGUn0aUbz8SJUk8nlUxxTba42UYZz0uges2fkB3BGIBnuosUWNBpwfuDqLlkem8KgPumi
	G+5eEwA8nA8nKzeXesrSnT1I/KzjYgfvWjt3KNk8fC3CYaVrWs9GDxYkwk309RR6d6ttgbjbH8y
	JwACFvpHY2Gt/g+vOIvuAtVzzDA3oaRYAHm3KX2FVbqxF3vMUjINyMRa1PDsfaVss6I3BjGPAH6
	k/AlwVDcGj5jm50LOjyvQ5NgIJ9GW6JgVLjPTHObRbKheTLCOu1UpN/ULowhJR6XDBliYrx4v4f
	+yPvEkT3V1kY9Ko72Alx0A5tNgNQ3nFfze8pyFgY=
X-Received: by 2002:a05:6820:c746:b0:71a:eb63:f39e with SMTP id 006d021491bc7-73ac69620dfmr19248806eaf.62.1798743627901;
        Thu, 31 Dec 2026 11:00:27 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 0/2] userns: don't ask LSMs for CAP_SETFCAP on creation
Date: Thu, 31 Dec 2026 13:00:21 -0600
Message-ID: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 2397c70f7645, which is new in 7.5, SELinux and AppArmor
policies that allow creating user namespaces can still stop them from
mapping uid 0. In Fedora, the lightdm login screen is gone because of it.

v3:
- Revert the two commits, as suggested by Paul, instead of skipping the
  check in SELinux and AppArmor.
v2: https://lore.kernel.org/all/20261230130025.11225-1-danishkhateeb03@gmail.com/
v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb03@gmail.com/

Mickaël: this means that denying CAP_SETFCAP with Landlock no longer stops
a task from mapping uid 0 in a namespace it creates.

2397c70f7645 is marked for stable, but no stable tree has it yet.

Danish Khateeb (2):
  Revert "userns: security: Inform LSMs of capability check during
    userns creation"
  Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid
    0"

 include/linux/security.h       | 2 --
 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 9 +--------
 3 files changed, 3 insertions(+), 13 deletions(-)


base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
-- 
2.56.1

