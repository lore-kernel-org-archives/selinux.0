Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635635;
	b=0ApGUkJH6UHs6csdG/Haxvqtx2A5Vn7c6+/QLZSsGnjUyJUqiUsAUz20NZe1o7UEaXKJ
	 O1771E8S19KtbNNXj6ahbzFAR3HWk1K1WrVTjxsGkR+QgS+zO3FcqPLLr32IMZOP0hYVu
	 ZK5DlvbMOV8Ir8MUj8ck7Hsae5zvQ5RoNlP08dGDhHpDPh+xsI4bDGcS1nKm9c3CARepM
	 XN0CKOmNo3+eauQs5mlFEjGJWtvprHb/duJhEK0li9CPFdB0vVVvrwwkx3I2t/FMhEoPh
	 FETGkmgA7kR+XW40cmn/N44OxnP62UeSPSnbtTqFCCbSWyHbNAwfUYAat2uFJQxNNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
	b=xZhv1UU6xbL5VX93bcclrL5nOmGzWoXif9HyxUqRvxWjQ/KoRmnE6VzZzJ0c+SOhkt/L
	 uqoWVFjj4O80qDipRyaOetLjHFA5DhQ0oqaOthpekoypA6HKQ3quJZkzAiazG8nyCu30F
	 HThuxcs59uDijQzwQJMqF3ntVtzj+5Cv8rM5k3X31+FM7CNf7j+PG6xgCwlHYahyQqGfJ
	 W7uinMFCF/HOBiF7MPKwqnJhaooZdY9y59W7ZrMsNqhj4/nDIDCnndmLO3CZMafSf54Wf
	 ae5QsyYhZmqO+mfVhcVQnvpaz4PdwW3QvKwoj1TQqRcqMlmxRPwaLEET6CF//CTLFqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AN9tmSHO;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065C2606A691
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 13:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065C2606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AN9tmSHO
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-483a66818edso3557327fac.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 05:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635634; x=1799240434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=AN9tmSHOGDVGs+/bzBOsvBbZ9GxO2l53aRffGdfUfEbt78uE3nNbMdAsngbJu2Oi6n
         XOqbsGnWWGiZyWwI850oKEvafUggzdU+OAlXmYSh1Q4TNSuFLC61/4aSIVhyUYGartvN
         xEUyRrfE4sXqHuhq7mz0cyqdwMILOviGre7ZxwJvQvwvUcB55wkktm2FKHVraUX3evX+
         g8btmiIgrmM5ITTyshRkwQg4Lhkavwaoed45LwQOtqjwtWw/wh0NpVEl2ARhvlXe799l
         9uuJOwmRQiQDe/VGGr+FycKU8Q+HZ76QLxbwAgxzELcR8b+HtWDHGkM2179R8VqUibVE
         KKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635634; x=1799240434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=HXKRHQPxJhE+uZ4B963AThzABizjtUZ8b2m+sln8JaOiojWd5h95LtAkSTa6GVcprn
         LjvGziYOhFe1qV+GUv1BXzQa4QrUHo2oDMEyhtiE08K/MoygunqKHh/GlrQuFJ6Sz65r
         rwPSawxp9TmQy8XgqOp89xIw2c9wa5rVAf4g0cwsQZ8YEoS/VwlpfwbnYp6ZMSxoWZBg
         CyYIbQF+yfLKpYvphk2NErSJqOmwgr1vhmjTFlm9kSRK+jKC8oq1F6StWwG2weLdJAqy
         jDRJcdSSzX2SetVZOkJ2FwXNyEkvQxjns1bEilQ0mtNIfr7MuI8j0lo8/iPV3B0qaBok
         HOvg==
X-Forwarded-Encrypted: i=1; AL+hErEp9GEcfLnOMi00+DW5Rv7eraBmiCAZq0zAdixfg6fRtlXCuT1er/elGVn31CEYmJIwoSDrnTSa@vger.kernel.org
X-Gm-Message-State: AB4q+uGrd6wuWuOTu+3QMuOUayfQ2xZaVhOuCT39tEC0Ar+LFQo2/EY1
	/s/qep/i08mRu33XtGq8h2Vs9zgG7BuIbAATWohmScr/VFbnKKEwlLUo
X-Gm-Gg: AZFdTZeRNiZVopTJDsNoc9OysfUHb3Mj2n3WM2lnTyONtciU5ksFVO27ufS84CfyGvv
	z9ZnRtV4aBPgxf6t8ju3u1UgvCdAeempHP2yxcanu35Jwcmjcyi02kzD+oa8qukoexpEV9UKKty
	VSRcB3KSWzd1llsJetUXrvWhIs6721sDg9+BRIVoLvvQYxqzH90yrduxAO1tKiotsHu8ROvHuTR
	A3mThtz+3oV8KkrmboupnxP8C6VzqebQQlQnTlaNJwwTD1MupLyvDj6dAcugWYyAI0owHmmsP+p
	5nnjCo29NEnA2V/65j1KJ7Kk470jRWz0EujCKYZSwpCcx9cpW2RiDlm/deTtVCu1sChEEE490Jy
	0THRRrKdH613GNDVZY1Bf1YX/Qg9uoNJRCV0f/8Mu+8egf/k6tQtQn0WlRy5Mtx6hfW957n8XE1
	PQw/KmnaONkqVla4xAm5YXWLJnlxHtxd9KvPR+SLk/yDyDegR4JVRyR1GQa0WX6zgDVqex+/HD8
	ehD8Z7xmmZaw+/vfrI9DHX+XdXtTK7Sw6if9fuIxAu84iSxcvq0iGkZMNEeanCBHPV2em68lFrk
	8Dy9ZbF6129uknklpO9eUklfUH9kTs8qHdqCO4QELUlij0K9E9918LTT/GkDOBb5AnyGmbulZuq
	oKr6K37deYHRNFnMQfQ==
X-Received: by 2002:a05:6808:2203:b0:580:45c3:124 with SMTP id 5614622812f47-5899b590af7mr23432077b6e.5.1798635633794;
        Wed, 30 Dec 2026 05:00:33 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm20389228b6e.16.2026.12.30.05.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:00:32 -0800 (PST)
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
Subject: [PATCH v2 2/2] apparmor: don't check setfcap when creating a nested user namespace
Date: Wed, 30 Dec 2026 07:00:25 -0600
Message-ID: <20261230130025.11225-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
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

Skip it if the parent isn't the initial user namespace, like in SELinux.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2: Only skip the check if the parent isn't init_user_ns, see patch 1.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it fails before and works after.
    I used bubblewrap 0.11.2 for this, because the profile doesn't allow
    0.13.1 to create /proc, with or without this patch.
    
    Root with a profile that allows userns but not setfcap can't map uid 0,
    like before this patch. With v1 it could.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..3567856e4a92 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if ((opts & CAP_OPT_USERNS_CREATE) && ns != &init_user_ns)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.56.1

