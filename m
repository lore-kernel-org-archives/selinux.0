Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166591;
	b=JEXxhWdRboEjqjr/HvtkXoCZ0EfRmyA/tP8mwIMydj6j5W7tOAC/JXLjNbv3jL37EARQ
	 D2/BW7MuTffGAiZWL/dTUBIpkdJrL9SJvw9umI40WdQ6EAuyZzs1JwLwrbdxKhI5WcOtF
	 sW7OzpPRL7Gsm2Io5+1E6ujWkTJ/8hm3xpVPW8APhbChThRwG8rtVKR8wjiTXrfZmlEtK
	 cTc2BBrmhQtAk60AW6q32Ty+hVhemhB8rq0In7h0u6dnO+lEQjvppgKbTvjBVFEaR+fH2
	 yVW2OUma7RIZukG6BupmKkKHklrI6wVkRZ9k9aBDTtzJKqa5eYACxU8Av0MwuLSyT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
	b=SMQ+00QDTdUDTNcuBd225kATakwQpiqeHqeK5brxmxZQ9ZcY3G6QEY7nc8lkMpyYyw5A
	 Gh0JZ3NKpchuurkfCq8mkqDtbCUfp+8ZV73qS2gUGfNfQCnff+64jCFgtjqW6qLiAwvZp
	 rgoFXEP6fNl/rB4DJPAHxrJZ9kZ0bvtprVAnQGhqXJb4FeJ8W7ZFyf2JGk1rYUthmyafi
	 2zzr+nZLBsomms++ICf7Ia+1S0fzoum5R5GG0t9lAlvLh9GM8v3SZRp7U2ycyBP596Eck
	 x8CdknlbigF0x+WU+Jx0h5xerl812RAaH4rOEW8jTU18GmwirW33utHdujSRS2vC9zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szmdOGv4;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87903606A322
	for <selinux@vger.kernel.org>; Fri, 25 Dec 2026 02:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87903606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szmdOGv4
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce4650c0019so202781a12.0
        for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 18:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166591; x=1798771391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=szmdOGv4VxclJUkoTObudRRl9ghy6fza9j1G9yqF4I7Wq3j/58HZXRgKw3eTBaGURr
         owF/HLrcxHSkF4MR2ODeKYV9nPqlywvD0lEi04XGGFYqL+Nso7PMxJbk3e0g91IuEOs1
         XLAn+ZQt92pGAwB9j7vKNyijIuRv9zmr88ekn8IaRXNN9hNuukY6WE6p39XXVIoyGvYl
         Bbo7MxTn9XE26YeOYljdPJtDbuPYSMjiNa+obyeU1m4FgdzjoNiJDwI8uMiUXutaTJsl
         bMa+E7llMj+zO+27F6vSfRR+e21eH2uABl0anISoKUgOCTPt8TLUzkA7k0FmGaI6g5jz
         HX6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166591; x=1798771391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=SOVXWj0tEKNZ0scjCcFTLxpQlFu8YadiJQwuZYeglP2iGACuBSUZkYcOzB7KjhlYIX
         YlJ/Y+mBLTKyMj1WFWKg07dI2ug6X3kMp6zz1P2Z9glJCHJAO5X06mOZgJ+PzJL2KrjS
         LcBAQjhkS7eGekFhgHa68/EDiQlb8hd3f2DQrVzObsJFRfv6hjcSGPsiOphRHLUKHMGc
         Ari4aPItkIzhFm/E7O5v+gCJ0roRTF5g3CjA6QZGBeaSFva4yizqNXIlMBPXTdxecW+c
         O1rWBZjGuAdSyRhhCWX8yNflNFj77JCBNQJvlEWcj4jJbO0QlH1G8D+O8r6V7QiyhoKS
         1wOQ==
X-Forwarded-Encrypted: i=1; AL+hErHj3SGy4zvGHKmBxeYRLqdRTYtEy3PhmoR6y7T1sOXTo2Yal1yrTY/2M2KdEiCJvs0K67VOPCEM@vger.kernel.org
X-Gm-Message-State: AB4q+uH1hiR9GYywgPxZu/qyrwaedHVCFf5WKVQEDzCUJsdMPj9ix/ww
	M3REGAzRwxcoy5ORP00w94BTCGgHVBd9jurcu9NKLRV1mbJs3j3v5jy7bXypHREwMrg=
X-Gm-Gg: AZFdTZckR97K/kWSp3UoO7ezKJfnMwqKNOHBZ3JQK2oZ2jFgSUhCyccsAh/jkjd6rvz
	DJ9HYAOEtZjdC//F8pGpMmvsKUhR+pMjRiBGtt8TKZ8rmgCPuA918HcqGruvOYdHlvYpOcweC3N
	VUhXVXwCpwLFltjnHoXMJID+S1lyIaAVgO8QtIcT0twcCFNdDB/I6SElcq7eI0QfdK9DjvrGMLc
	wVHIpbITfPqf7TLUsA0lpJU8TZxlMg4eoAbflirSbUcr9/62Je13E8Lmu8R9Bs6MQBa7syYSHl/
	S8E3Jjwg0PwuC+ymuvBB+yy2jFlRSlKfGB2qaEl80uv3QAy76l67p8hxEFMracq9PCL09Egqzur
	yXZNFC55Lcdc5UVNqdPdTVwHobDH4wJuqA9YYub37R6Oq1AW4u2iS0mC2fgU2YRvfK9VnvVpftX
	a31lSysdRWPC3CMvXbZDG0lCi4WRvJ4aQ4L3uC1hwZ4uG7CIrNvlBPKPf+7k8cYe5E4FiSIgqLv
	Zs6miWOa4nohl0kh0Ggt8vR9SX4qnW17sRZrEkE5vEjhdKHHaKClkSdSR/oLhklUpTrzy7C8ScB
	07leImihULyT8mnHxtfV2KmIYE36IjEQtZCcRemR4L5R6FjpQhxifdW6ZRKP/JSjDy9OS2WaVx6
	G8u2dC0bIPJt9
X-Received: by 2002:a05:6a21:608a:b0:424:fe1e:ecff with SMTP id adf61e73a8af0-4306be78e66mr8332113637.12.1798166590729;
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm1162177a12.26.2026.12.24.18.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH 2/2] apparmor: don't check setfcap when creating a user namespace
Date: Fri, 25 Dec 2026 08:12:54 +0530
Message-ID: <20261225024254.88465-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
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

Commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for
mapping uid 0") also breaks AppArmor profiles that allow userns and
sys_admin, but not setfcap.

One of them is glycin.bwrap, which AppArmor ships for the bubblewrap
sandbox that GTK loads images in.  bwrap can't map uid 0 in its second
user namespace anymore, so loading an image fails, and nothing is logged
because the check isn't audited.

Skip it.  Profiles still control the creation of user namespaces with
userns rules.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Found while fixing the SELinux side, I haven't seen a report for AppArmor.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it failed 3 out of 3 times
    before and works 3 out of 3 times after. I used bubblewrap 0.11.2 for
    this, because the profile doesn't allow 0.13.1 to create /proc, with or
    without this patch.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..0162c66d7986 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if (opts & CAP_OPT_USERNS_CREATE)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.98.0

