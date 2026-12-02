Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217985;
	b=uGn17JJzym0Huwr/pATZ7Mh38G5/uuP5MMOdc6+UNzR9okqThBIMz33UAWRymeRI362Z
	 4J9sumgBrxd52haRSY42F+meBI38CBmOcAyaCDuwPtszQONMLchisLeFDOeYDmBeT/pbR
	 pU7t4/pIozFv6c0m2JI0bP3ItxCQKn1fcZoWaunTN+q2DfXezK4dRQA81Aci5BAJz4OlV
	 RL8D06WD0RiQZmKDXl5MnyWmrtwVgusicF2BeRwbd0xTQLj4Wxagn8hXcChQKviAmc73G
	 dw188jmGXWwGh4GNp9Rv/3tIup+ksE+zT353w7fevoYlf5EBHVdhV3TAVfiZINIXYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z7qbFBMWyRBHsviWwUjuIB2ssZiEl9FcQ+axDApNPYk=;
	b=aG+u5+pgTD8tD10Uc+OG9pIHyjmJOkzBDWDpg4SqljQ2mNQnlZCnhnE8OlVAs5I929Nc
	 whMIhmDvrzbg1F9oveNQViwhGcA4CUD1nCqk7RRsCGkpUkeNMKionH+CNbI0XOYQ4/wow
	 xKEFS13Oslo/okr6kidla5FtcFglgx0YDjyMDnOX050wJ3yZED+M5iJ9aDV4718tqCsWF
	 1ezBtn3lHwEnAW72eDhg6YO263wSashPigGY9hXfAxb4fW9cJJVJcWk/jwSKQ+fbPcCwr
	 00ESUr7CaRNUlvvsDR3qOiVfzXeEPg/XzfzVVcHaYOoTjJsc4xFY5RXPAK709qUKJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBH20lrr;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC69606A327
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC69606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBH20lrr
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f269e335eso1479895885a.3
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217984; x=1796822784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z7qbFBMWyRBHsviWwUjuIB2ssZiEl9FcQ+axDApNPYk=;
        b=eBH20lrr0x/VbHPYuypZ6RtHTQjegAIsrZFp7LQq8kArkLB+ZBVvCcoo0XeRjjFqTm
         yoKGCLdNhrlYzk2w4WSFH64P4EjDhL15QZb+6eS2gDIO0iqAdEJxvax+49DtxXe3uIcM
         J9x7flUv7Fs5jrT2qBFEcnjpqXuUyQ2B/oUyJhYG/StVz9x/VX/JqlBnLFw8vuqIu1Wb
         SoarcDqDrFE98W/tfCZ5Qkkq+/sWkxQnpcZ9EOE5gn/sPgRa2L0vdsvcV8eGgYbPgCqq
         kQwNhNudYvZSGKirmWZHqTsfTFJ3Bm02kw0UYQJ6nEllPQrV2wDLVifX8lAcLDi3ECnt
         RR4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217984; x=1796822784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z7qbFBMWyRBHsviWwUjuIB2ssZiEl9FcQ+axDApNPYk=;
        b=N21shjf5wjN4hSw+m6m1U3eN/cJKDBiLSOoKfJmuNimHNhHNp2R2Ksig2x/VFksEsm
         7e8y/nVLsv9qXq7o9TEeGL6llRtHxlzGw6cXeFfP8/SvPXZp0yR7gXnXApfMUAZzc9UT
         GiHNeCnzeeEeOZ0fq9fuQc+zfpbDAmBiphymurWCuj7Tq6JgxoOxRSQg7O5Udrsmc/yY
         MkikNAe1OLsuGUkXMn05tdU6GoOBMEfuy/8PlYKaUPhttTIXPKi8JcwBJb5sFDUXybin
         Pal5Qg3KbxdAIvgJ7cGFACljv6+Nmwbuptle/PqG8bpxHSDxQY/xGzXsgrYAYGcBO/Gf
         OG6g==
X-Gm-Message-State: APuU4Z8eKCC5XCAogswboysAiBBLLtZEQhYGSVznBtDmWgm15IhV8VQS
	fu4wjjecxaR77XLtIOtSunjXDxeUybIz0vEnmAPRlt/FnRlQdaQcoYTgYRcOX2hi
X-Gm-Gg: AZFdTZeJOt2lSw8Ko23cSksMlipT8iUK7o0EaSNwTEpQY/AcFHZlAuQtHoa0QWlWzv7
	uqDtEtb6MchuyewAriQDobNROijTIVGzr5l/A+scBZw+AQB9+MkZRkmyR+avKNZ+tOGWpMOKv4r
	lBSUGjd3Y0nmp3BN+hCDk3PYM62zlF53PVCV6w789/FQdxsZRqmnw9t0QbKRLD0Je5pf3w/AocW
	EANx+RgX1yd3NYc705wGh//9rT050YKEC+CZUfyr/9yMA1dG+1N44i1iF/inD7k23BR3nUib9BW
	vrslH2sSxEG/d1maIQoNdnUCB8rU2MrF99bzaCuJduS1gWzsm2TGWhrHrCut3e5vN8xRxfh/Cko
	0/NfAMrCDBTSw8Pzp4DdDYKzyUMOKv0HHeolHyFei72ehM9LnGuCxXPRhsFEo7TaD+v9ekag05+
	R18fS8OJix+ZSsdHHZi7/wDPQ6C3Mv/KCJZVSqDlWVpePqV125Gafu6TuZQrSmsDnzANY9fzITQ
	dZS6fd89Z751tQYyaPE2bi0zBR5J27ruglsxKHHBUkSelLY+Y1ZWPX9PBkHTcdAWz1qOsOUwtDj
	4gYV9ocl1ovL3vxy27b9F7KruWghLivn6KBldvYIAOokzsovyZOYRJ7vYMBgy/vXf8zbj2/TFVY
	q0BsajBUKAdz5QF966nPpRoY76ucp938NWFLZE4kPX5cFS0f6kdz0DkFyczwUHWSt/NIqkizYYz
	Mt1mnQ7ExhvyYT3yEkzS621d6DfBpVUkWqD67IuvNSYmFAeg==
X-Received: by 2002:a05:620a:2856:b0:949:ba09:c68 with SMTP id af79cd13be357-949bab5a3ddmr7442630885a.76.1796217983998;
        Wed, 02 Dec 2026 05:26:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:23 -0800 (PST)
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
Subject: [PATCH 19/19] python/semanage: keep import records in the selected policy store
Date: Wed,  2 Dec 2026 08:25:48 -0500
Message-ID: <20261202132549.117317-19-stephen.smalley.work@gmail.com>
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

Keep all import records in the policy store selected by the import
command; do not allow specification of other stores within a single
import.

Reference: ANT-2026-B1FWTCW2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index 2188ec5a..4c1b65db 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -206,7 +206,7 @@ def handleLogin(args):
 
 
 def parser_add_store(parser, name):
-    parser.add_argument('-S', '--store', default='', help=_("Select an alternate SELinux Policy Store to manage"))
+    parser.add_argument('-S', '--store', default=argparse.SUPPRESS, help=_("Select an alternate SELinux Policy Store to manage"))
 
 
 def parser_add_priority(parser, name):
@@ -871,6 +871,8 @@ def importHelper(commands):
         try:
             commandParser = createCommandParser(importing=True)
             args = commandParser.parse_args(mkargv(l))
+            if hasattr(args, "store"):
+                commandParser.error(_("Select the policy store on the import command, not in an import record"))
             args.func(args)
         except ValueError as e:
             sys.stderr.write("%s: %s\n" % (e.__class__.__name__, str(e)))
-- 
2.56.1

