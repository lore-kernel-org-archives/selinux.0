Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365396;
	b=NbD63FnOV6DtwdDbe0u3eLuz7jdy/7DFyj+o5Z/LUH0l19Jp026iJ3EcdY9E92iE6iRn
	 Z1BF5Z36LLQYHqqYuEf02PS4x0uo6lQSXhboTOnYLeggUoAODG8zNg6xHijvP3LhSs9NV
	 n8+slIvykA4eGj3RWDAHvTeAq45BjFiou9Jn/bAQReCpm3iSDrAhp9t1CG0C7bm+EpMwe
	 r+sEwafluOOdw/w8zaRtXVoS0v2QxAnAv0xmbm/FtHWr0SFAXARQ1L4MKfmqs9lnrQ7Bl
	 p1pbcosDMfqQP4B1RXRczQb121mASMgSycgAjVGzvHfaq/F8Ig2tktERDUaJjlrgkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8EpPb5xdsV+bZcODuuSGkHsRlMsf1AxN7mChqtLPHLA=;
	b=iSwdTU29dEQb1MBe8ZAJU/wEKUcWg+pg03AWHDiSSVAbX/hLy+pt6lcutfrrorH2Fv+R
	 TeJa+Nj55lNF+T9eftcAQUza8KDCpomEsztL/VPTj7no8+qctIjLbzTbqiTYeVHNQXInZ
	 BBj1gniz/J630lF0cFCd3iyYTa615pW+LWpZw1+EkebOGNTDLlvlWBF9yMfIgTGlC6SoX
	 Hdln239VUw0/G/8/Fkqnw9rn0EChJ4OL6OQc9zgzFhuE8NO0f2ktYAAQzTiO91vrlF9Q2
	 bvkZ0uRMEeMXWoiKr1oEPbg6XHfy2ybBU2HPsNcOsf1DZ6MPoWL0xQRGPjNs2+NTONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4F1mp2P;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673BE606A324
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673BE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4F1mp2P
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c3441515fso133260585a.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365395; x=1797970195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8EpPb5xdsV+bZcODuuSGkHsRlMsf1AxN7mChqtLPHLA=;
        b=n4F1mp2PV1qdgbe32zg9M+Z6rh6WgpaMNH3pKH/aZmcQDVoawpV1+c7nBWiYX7UO+g
         g4tXTzfEHC0mxCsXXt84XSmXvR/xDtYUduMWN3KJBwU5pzrJwXwn2W4Of/x7HzNVqKzm
         mL4L6S5r3i80M7YBDgRSqpr+UfuosvAPzpAt60Kns30XtYQ3t71YEd7OaVfN174yLXJP
         W9N6Dh2JHtpNzdkJCjwt53Dzg8OjMu+tiVVcL6lx0AH39clWfECnyL4nwThHRb5q8zwc
         QB5KT6gP68KC+kulQqW0Pron/9Ol4JPUoAMLeJMhzizyDjgMdpboarDm39KmaNzk+777
         3qLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365395; x=1797970195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8EpPb5xdsV+bZcODuuSGkHsRlMsf1AxN7mChqtLPHLA=;
        b=lvzH+KuboA96b6fGdXIJcGmHzlKGEoSH2nGZnKHyDuwo2KiCzdXhP8t+MgwMF/Eh7b
         kUC6W4hlmihZv++PGFa7yEyqxpBvorwg0YU3eMTxOSaAT1CR4Ivk4u/byGuDkaBgbQPa
         CVhZxxjqpyiIQEsbbrAGM1FQ4qXomev6BqDjLtyQjWsXqW0NBrD3r03/f52vlIaM0jbR
         VrYjV7r/HWtlfGuW5321QQJbmKUcCprE1iJ53mV5m7NS4+UdjhvemzuAqF8Zr3Kb9nA+
         bAmOUSBAL7mxsftQg8wHPcoKDaUNJWmk1xlSbqZmBI1GOnhrKWPAUON833QJYG0JsBeA
         PpsA==
X-Gm-Message-State: AB4q+uFHO6wUdw/2TkGfCOAcNkSel7N9+mBVbtd6BQI3QnMhHjBapHmJ
	msey25NuPmPf1U5Zl6DsOeF39EZOjtkw90LSlX+lmPRGWG/SMWpsDWnpcH2IkJga
X-Gm-Gg: AZFdTZdjKDbTfVDtaUKU6QjG7jOqMeS0avNE4MKik2e9QhbVHmf+ZZV92BpTpjP7pCf
	BJE3a/BBVqa5Ar2ymptj55IxGIhbm/8SgEeotrDPouAsCD3j2MTEiIfM/0fPNReNeuvWgbGrxZy
	zPXJqXKnTnmdTGJ49WQMEsbgT/ZGOXFxyh8dhZZy3dRCt7imyFi9vdBMDGzqqhTDqDGZrEuoqX3
	8fSSaf139Rp2NyxdpucdP1kKWjUOhNt9EmHAejrhlZYm96zk/PtQHcj1zMww3+JyD5KXFim9iTu
	X5APsJCcdQamXnPfU3CGyuduVKFJfBkb5En7FS0wxp8MbMXg5jS475uxUZ965ae3mEHobdT+pjc
	v+sj+94COtaXZ6XNSqEE7Iuc2R7OKvzK7I+dVzNG6DBC0qT2F6PIpn2vt3Im23BVyCafIi08nxt
	tSk0AU1yn4p8G9z5V5BWvQWH4Lvn5fug8qfYbluJt0v/LcTZxu1WikX5f/lydvw1mEk1YWXQOxz
	1JxDHlYA0qEhJDFVNVqRCSUmMT7HwLGkerSQEL4gYkaOCIN+oxJkIZka8kgC8ZDrWI+7Z8byj47
	qiQKzPq1SpvAEZ47WTEGAWaaPW0HUqyxiDWGZiqiZYpqdLoFaipHetcXYHtZcD+UES3my156g9P
	bKRsjF9NF6vPcPkMhedhPfoJIUkfObeOcLNIeoC+X/WHkEUeu7AStI2tMCwiTN0IczyWcHw+jAn
	Q99Ke52voue2M5qnCLzdHLek9idffI93KzdwpGuORqX1Rue/7AR9CtpPVyz9LjfdANJGNa
X-Received: by 2002:a05:620a:460b:b0:949:a58c:2f3b with SMTP id af79cd13be357-94cad2f027amr676639385a.22.1797365395213;
        Tue, 15 Dec 2026 12:09:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 03/42] libselinux: keep a fixed enforcing mode when avc_open() is called again
Date: Tue, 15 Dec 2026 15:08:58 -0500
Message-ID: <20261215200938.397364-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

