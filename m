Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743637;
	b=1qYFcbrDKDGN3lzRWcre8j8pUtonzZTC03PGJVDer4f6ymEYlDfQrpjHsZuODCeEmlUz
	 Dgj+D+BK3VJ4w5W37AfQxhUgaTRgxAyZpEkm3+OpuCVll7rbntQYH5yLFtkKkNOzCoJE1
	 T71AH9Gsp5pM48/cp0haizJqQV41rkIN788dto+tCvkG/yxra71uDFQ0Y/PTcMl0+3xVz
	 rS3qIEX6o7fsnl01e47t7GxcHol4osU/GSD4H39MddXWIHWFqj0QHfe51cNYsksjGNfft
	 nRtz+bx4Tddt/99tZQitay7jiPJn52Tdh6Z9DH0/BnnhFM89zdGokCLVrClX+fVDcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
	b=LNfR05AJBz9xInnSYVTBcwq4XRiRlF9Ht1tQUrsIVrgmjA6HR2UcnEH2K6gOguoMDsxC
	 hacBvrSTR3Eb2vjdMewlU9D8QhglgAeBPNKQCjHx/IHe6vIR5y1v3uzaAyWNN5QlMgZEv
	 kZ0vul93/3gorIKkz5BnrSqTBDZ6Iv0hJRvkU3/GrTLk80Sty05ZerQCLbqS+IsMjdoPv
	 9JVW9CwmWI1LmAOKTW4O+cAXxIlb/Q3X3DQVne87A+uq59xB5gRsB6H2ICUq+vn7xE3/F
	 U9veu8joRRR90rsXY1FyeyKbeb0CTMnmPabgCpIF64XznDV0peHm8BZL8IURDmU+B/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fW4DouGX;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD554606A687
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 19:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD554606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fW4DouGX
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86869a01f0dso2443948a34.2
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 11:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743636; x=1799348436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=fW4DouGXtOIFaQAO2xJzDVoh/ymom9qhJKkCIaenWz3DSiFqswgVnyCgjb4hu8KT0H
         OKrqh4O1SSu92zAnMvDtYkMu4U2IJ2CscQ9q8Woo7HUbom+ieljAc9dao+p85Hhf1BcR
         hf76dNuZ+Qmw0jtMBxpUe9hfKvSwOLe+3WTO6Y1A/Xd/BJJLJksem3wkgCk8G/sVH6mL
         RXmyZf0RN/nGNX13Hqwji0s8p9/N9+1uc217Ka9SDB8YTrbfOrx5PoTAiOJJtGIzSoqy
         xxBVpux+gCFFW1rrXJG6WAODTD4eQ9MtzvCmDjwPCFAWfO4eNdeyg5lyL3BwnCu5Pcjg
         v3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743636; x=1799348436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=2WXN7cr2DByHc4slV587wM1Fsye2q6hTPHluZh5TraKH/l4VLMZxUFj9uIuMdwdDAN
         UyIdY2I/DawjkCGkj0TYW1r9fIx/GWLWF2lSeUvBTO/Odk+5/D2S9aa7mWTxmFO/tYST
         JjEoxPFgjNCtjArg1aJHH+VrJbIznGfhsi3NCnryCp5BqkoanBrmrRkdcGl9GYJuD+8I
         y9GCi0ZwA9Z4qWKQT8/fViHrsYsSYmXRk6Gi/V7Keti4+3/3bSPVfxaKARvSzVgEHxQB
         X3Gs8ETrVuHD33qHHTkYl2tXS4dJqdDWum5+cdtQnEhxaGB6FCDS2L2kHXS30E2NMM8h
         bivQ==
X-Forwarded-Encrypted: i=1; AL+hErEFWImpgXP3QwsIXs6SgdI6YeDmsRLWLdSjzFq8UsukRJrvrSmleM1PVhMtx4Jdw4h5mvlAN0l8@vger.kernel.org
X-Gm-Message-State: AB4q+uEurTqOHQLllZkEDAZEuXsPnGia1vWDM/EaHgoHfO5/cvdTOa3i
	LgoKBjuD+5vQJueEmFWD94OHBs5Jq4qJAcvYMOOLMgdGg2DCS+eKOyd2
X-Gm-Gg: AZFdTZexZn0/BBs542DbsNXFxipCjGB79oDz16stVH3ZuC2H9G0tzmp53Q7kn3Gsyk0
	vhE1gcSVZyy5Lp0Ss3hFiQOWjvbEikjWoc5eKuMCq/C2KuUH/rXJwpsIGv4Qxv1xcDr3OnVfNyD
	SqOBkycvS91HVWc8erTCO12EocVGc88Az5rauO9B4IgRzPw4bU5u8+3dl+OU/uVlMbWdJn6v56F
	KtOl9pIqVwIITDY6+qkwMEWbkiIY3n1yRSrgDDxn0f6U7+SwZ1jQcw0iJ/C6+erCQ5l10yKFbi2
	B9ARgZ7QXiA0gEj6MTKOrjI8A7FRvD+7d0yUN0n/InibscLZGzr/YXm1CEKoe23cRRk7Ivk5FXK
	N3H/g8ClxAlGRghWS1qPGFTqSg1Ze5EjD0zUGs+76Nd56Z+Y3p0dutA6Bnxu6nqXYO48jz+pr/N
	9dwPdbEtBCMShrhFbhpiLMv05I1RJMEGpVM4WIyjFhzps+ENMCky5IRBCWw5fLZY8G7l9sbKnAM
	acM5l8NqdTH6ztdbwx4AvorS2qwIpR5LLMgJE0C54jtIJET1Jp0G3QhBE/YINqpq/mmoDEpDoGm
	O00Lskf1aKBmZaG6b+WnJVyT7AGk7ij/fzl/2+/rYZTj2NmlOEsV+uYCBilSZAbbPO9j/0NSLr/
	pg69k5rsh8SFX+I4G1g==
X-Received: by 2002:a4a:ee0a:0:b0:750:d75d:c46a with SMTP id 006d021491bc7-750d75dca0dmr12792475eaf.37.1798743635565;
        Thu, 31 Dec 2026 11:00:35 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:34 -0800 (PST)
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
Subject: [PATCH v3 2/2] Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0"
Date: Thu, 31 Dec 2026 13:00:23 -0600
Message-ID: <20261231190023.147890-3-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231190023.147890-1-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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

This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.

That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
created, and if they deny it, the namespace can't map uid 0. Existing
policies never had to allow that. In Fedora, xdm_t can create user
namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
two of them, fails there:

  bwrap: setting up uid map: Operation not permitted

GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
there is no login screen.

This reopens the gap that the commit closed. As in v7.4, a task can map
uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
Fixing that needs a way that doesn't break existing policies.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Suggested-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
    
                                          before    after
      Fedora 45, SELinux enforcing:
        lightdm login screen              missing   shown
        in xdm_t, as user lightdm:
          bwrap --unshare-all --dev       EPERM     ok
          unshare -r unshare -r           EPERM     ok
        in xdm_t, as root:
          unshare -r                      EPERM     ok
      AppArmor, profile without setfcap:
        bwrap --unshare-all --dev         EPERM     ok
        unshare -r unshare -r             EPERM     ok
      Landlock without CAP_SETFCAP:
        mapping uid 0                     EPERM     ok
    
    The root and Landlock lines are the gap that this reopens. The namespaces
    setfcap_test selftest passes, and the results of Landlock's cap_test are
    the same before and after.
    
    An LLM was used to help with this patch.

 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 8 +-------
 2 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 370961fde45f..91232053775d 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -86,9 +86,8 @@ struct user_namespace {
 	kgid_t			group;
 	struct ns_common	ns;
 	unsigned long		flags;
-	/* parent_could_setfcap: true if the creator of this ns could use
-	 * CAP_SETFCAP in the parent ns at the child ns creation time.
-	 */
+	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
+	 * in its effective capability set at the child ns creation time. */
 	bool			parent_could_setfcap;
 
 #ifdef CONFIG_KEYS
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 46e0ea2bcad0..7491dc4c05b2 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
 	if (!ns)
 		goto fail_dec;
 
-	/*
-	 * verify_root_map() relies on this once the creator only has
-	 * capabilities in the new namespace.  Let LSMs deny it, but do not
-	 * audit: the creator may never map uid 0.
-	 */
-	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
+	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

