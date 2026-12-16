Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437731;
	b=3Tv560bMjWrEwoztZWfzHJMxzIX4BquO9Q9xNsxaM/EugqU7b66B4mwFKojuZ4kw+opy
	 oYo1xmxSePX+N7zpXqHlQQysUGkL5ezn8pdVMuqx+lPu7eMgS/ZtErrfDsSt9Sp3MtJkf
	 9MdSs8UtXNjAl6/Hf9s8PXD9C8uBNvEAsRDWlp6pm512HuobXs2oZrQRs7+mvQ4cbzSx8
	 U3qnckOGuVch82JnEhv4HDSkeZowJCrV+1iX3gDH4R+7TwcxGJnAg2tbC9dmZzuhF230h
	 zWBefNSlM9pbDI2gmHdR1xxnzD4H3nCryOEKruLFj+36UMa4zHq6UV/4oj1kJOuD2hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8EpPb5xdsV+bZcODuuSGkHsRlMsf1AxN7mChqtLPHLA=;
	b=gEjTgpkJ5swGRe9lvPCTVMb3oimOW6QaU6EDw7sOQDQbNuhoJV61d0gHLrh1aMpfJnyA
	 hbI03GuHxCwxyPG/xcB4dpbyAxhQ5Yez0YvTxMJOkvDFPijbiMw4bnL6VLOJ7OG1p+m0i
	 mcHCZwX+ZhcRn6u3g21HTSPGwaaklJcz3Dx3+movG3FgXaQG3OcdRv1xK3pgX1HJ30Rtx
	 GqdCiifAZiGD2KXNFo7TIiOOO+Roo4Duq53PrDv6s/auWty9UfxIbSW27ptDVjQ9hhqZZ
	 DUXIyeVSgWFqCNpjvk7Hbi8DoaIPwoiML9CQdd6CqdsXxOXasMMqJJMXDzzQNnJxSvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPs6DUTj;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127F4606A327
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127F4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPs6DUTj
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923f5ac8741so21024686d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437730; x=1798042530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8EpPb5xdsV+bZcODuuSGkHsRlMsf1AxN7mChqtLPHLA=;
        b=CPs6DUTjXloIKCa0YRkiG8FQXXkkGugBOwbrRhaMGF6uBCAucUdWITiZY1E0Vg4hZr
         r4Jmey+9gIEYOhZd4WI1pGZvrNNsJIo4sTnGbtd+3BSBQZMeVpmJuW1XENxyMzPI1wvc
         T58j20Qe3Hg/9EQjQQ2/+ALEFQKlAAqLsoRJsPkQ3NCr8avnLnjJXHV8BhrGnNTMe7i6
         Eef3i0NKcYWegcwYTd2DW30Nmv2YbqlDLdC39l/GBC1YkHsYzO3Hul4PdBzgbStKl3yG
         i5+OKINCOm73uvHm0Y8e2K8wg+4XHGnjdyl+JcArTEy+jyZfyTyohNqVLp5VtYtpvJnR
         r94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437730; x=1798042530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8EpPb5xdsV+bZcODuuSGkHsRlMsf1AxN7mChqtLPHLA=;
        b=VWwpynJa8wXtjSVifbeH66KeLasOUwHQ5gkcJzz1iZcdqwHlVIYL3FnzucEHnlr8hv
         se8IxNv0HxMa1puCYUTQtideA+uUIEOzxvUbr5I/xhXXBRkOhALtRmLbL7HsSAG9CXTE
         aLh47NhvWix4vrQXcKclF9kGpSE2x8KnvX90/XvjS2D5r1rVbPWFOH8muKwQ42HvDG1S
         OePGD/cImoN/GbeieBB8VHShNlxCMbiCq46tiIM+ZYxmAwabPmUBaaos1WHYs4n8jJoI
         BFvBzIPuHUPsWAG4o8kOOPVTThcqXv9xtJ6t32i2HlkKCNaQUM8rTSRR79yGufDwIVc6
         M1qA==
X-Gm-Message-State: AB4q+uFuAauUnNDxhBg1DU9QByptSMRuchmgFme11V5LeQYSHPszQft4
	jmNt/OQssIhFGrMyPK2h16TyD0cvOhQb5dxIcG2pd6LokFah/0BS1h89TZJtOkVM
X-Gm-Gg: AZFdTZfFEwb5RiQSTGi7TiN+84/HucU0kwzIjFQTh8xhzODaSmPb829PuwU9ntS7dco
	9p+9tLTW1rSqSIUh7rTtxY5YneitXm876PWm6VpYt5Km1EAfGEUiBRBvldCtF4miNKryN+18CVy
	SDTmKI6zN6ea7/kF1XfJ6juBqmrSHVCWG1VeZzR/5egtW2pYUyvvg57kgzQxvG0y387YpUb8wNC
	4WM42DcF5WXiGH4B5i6Um73r4ObsY9PDo1exj7yve9r9Os4Uyc4c3/UtdHPBJNFKMiTXICzTkSy
	fIq0OA5l2R7PEWvJx52gtqLOV2GC7LbnvlWzfvL9fXXviM5moNZrvcItR4Fn//deTXn2XAP4kfA
	IrU7Uft18l4v7fGnc9GO+E410/A325M3ckJYS34qrpeQs2zi3O3EBQ8S7pcwKnuco1+zAep3BSI
	1NrAN3A6lDet3fryYtI+gro4EXiQLeunktlh7X0biOH1Tw/INwQYMfNTsoofspGxtERTMc4k0h2
	oKOyvEPJ+Tx3NQukWyXnW2q6S6tg2uHNtLIzo3osQ8l5H+LVmYgr/jE/HSckIfQBfsdAWSuDkrE
	M7ErQH3GqRdhJo9tazIsJCzX/DOi2o4TLYDcTLQN2/ur3V8iRHZDfn1saitYQhxvv6cY2UYGXbO
	0zdftqUlAoUKbOkJ/VYpNhPTnGWWUHEGwohV5Qbft6lMMxwqvjA3YRY7qJdAAXEltDzv1IIL2PW
	I6IvJ9dCtWhYcHqzg7cfRe9fGTyl9jPryjw6Obbek1ZVrHbQ9gvUva7h8Zyrv04Ca9LFfq
X-Received: by 2002:a05:6214:4908:b0:924:2aaa:8010 with SMTP id 6a1803df08f44-924355fe8c0mr53714636d6.3.1797437729809;
        Wed, 16 Dec 2026 08:15:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 03/34] libselinux: keep a fixed enforcing mode when avc_open() is called again
Date: Wed, 16 Dec 2026 11:14:38 -0500
Message-ID: <20261216161510.920406-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

avc_open() clears avc_setenforce before avc_init_internal() returns early
because the AVC is already running. After avc_open() with
AVC_OPT_SETENFORCE, a second call without options, for example from a
library used by the same process, therefore leaves avc_enforcing as it is
but lets the next setenforce event replace it with the system mode, which
avc_open(3) says is ignored.

Commit b2419af80406 ("libselinux: do not reopen a running AVC in
selinux_check_access()") avoided this for the call that
selinux_check_access() makes. Fix it in avc_open() for every caller: only
clear avc_setenforce when the AVC is not running. An explicit
AVC_OPT_SETENFORCE still changes the mode of a running AVC, and
avc_open() after avc_destroy() starts with the system mode as before.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c                         |  4 +++-
 libselinux/tests/test_check_access_unknown.c | 22 ++++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index c9009bb17f1d..01c6a12216bf 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -259,7 +259,9 @@ err_locks:
 
 int avc_open(const struct selinux_opt *opts, unsigned nopts)
 {
-	avc_setenforce = 0;
+	/* A running AVC keeps its mode unless the options change it. */
+	if (!avc_running)
+		avc_setenforce = 0;
 
 	while (nopts) {
 		nopts--;
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index 1cd89008ed4b..891865b48646 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -136,6 +136,27 @@ static void fixed_permissive(void)
 	expect_unknown(1);
 }
 
+/* Opening a running AVC again changes the mode only if asked to. */
+static void open_again(void)
+{
+	set_mode(1);
+	open_avc(NULL);
+	assert(avc_open(NULL, 0) == 0);
+	set_mode(0);
+	set_mode(1);
+	expect_unknown(1);
+	open_avc("1");
+	set_mode(0);
+	expect_unknown(0);
+
+	/* A new AVC follows the system mode again. */
+	avc_destroy();
+	assert(avc_open(NULL, 0) == 0);
+	expect_unknown(1);
+	set_mode(1);
+	expect_unknown(0);
+}
+
 /* Without a status page the mode must not depend on notifications. */
 static void lost_notification(void)
 {
@@ -191,6 +212,7 @@ int main(void)
 	run(follows_system_mode);
 	run(fixed_enforcing);
 	run(fixed_permissive);
+	run(open_again);
 	run(lost_notification);
 
 	assert(nftw(root, rm, 8, FTW_DEPTH | FTW_PHYS) == 0);
-- 
2.56.1

