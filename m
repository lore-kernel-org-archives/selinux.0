Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798818723;
	b=n8G8SCmJnBWLnpQv4Xjs3eUO1a+6jn4hWjDS+QbAclxSXCilI2dVPOWqS3i4hJ50oMlX
	 iBiKlKmjIMirrxmMAmFIRhdzOApIj5rGwo84NfW0LHqu0DCoSBwSjlKqD3FZ7bY4NIq+N
	 CFj4VxcXNAoQsey1LLbxejjpE3bWXDuCiSrYTOGiSRonnPUVRskehc4SXUeOaW9RmTQI2
	 gJRjw8oAOQnFiP8EsFaYjl6zDi0Gc2xPQXhAJxAaBB8KIO3rfgVH1ooukvSd4xbgveHpd
	 no21HkQ/6EWlRuBNMzB5/x3HJeA9b5IPdzkSOGHq5/GtEPoV8Dgbl9JMqcG2O1RkjeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=+1+qqDOS08gVCHpBLmlfJZ1tyRiCp4mtAAghUgz1xHQ=;
	b=268wk7TmSrv9IeRz2DVtZRCfDoKiG0hBHo97pf+MZGDXPXCmSMaFp4ty+ju5UG08/9Vf
	 g2OBhsNUl5VSF7BU9aNCPUgbsTlZi4cfqN8mAXVsxcJl1MkYCt1is6DvWzdWN/z7ddQ2Q
	 Bm+bpUD5Mg5rUAC71nrUW67cV0syDYdxk333s/55hRtuKTLIF+ZP4NKmQZTeGuzZc6QV5
	 bSbu0ZKJC5ge4+yc+1YeXDSuU9KK5ZyvpEwbte5EAtC+Ode85IF+eK+zKiTlNVjviUPMG
	 VsgamugCUeWeZC/B01d7OxIGY2aoXhXQKirngodjIw+fT40IQDAMUk0vXxW/RHsqQ4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AW/iE8B3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A0E606A31F
	for <selinux@vger.kernel.org>; Fri,  1 Jan 2027 15:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW/iE8B3
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso14257244c88.0
        for <selinux@vger.kernel.org>; Fri, 01 Jan 2027 07:52:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798818722; cv=none;
        d=google.com; s=arc-20260327;
        b=iEY9FWRcjoF6HZ8YS4wELzy2wxBZ0ncQpZvlZO9pcF4+pospQRJyJUCdc4ouX4ZrSv
         SVxTh+96+pnuVZIT+vMGgBBKHL1mNbxY2t1R1LwXcufbgiwh8k5uTYfZiJ59Rhuh8sG2
         Fpf8npmwFAxVXprHwJermTUpD55v2RS73p3kOQDG8UWUb3A4WE1V8SEi5UEXWsCe1kyN
         xAT/i54xPGb0jP1JMZ0Q0KbVjD8NJSa4zgnBG3sJadChmpLdM0UWYy/jrDHCqexdInGT
         A/eLpIK2GOkjO7OgLx+LnKYbGdIszmHoKEZBejGAKlX5prnObGui0CnaAuOZDEWouMCO
         h5Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+1+qqDOS08gVCHpBLmlfJZ1tyRiCp4mtAAghUgz1xHQ=;
        fh=l2l+BKIhep14i9a5yxIzwDvgNRHYkyJlbYDDp8LiW6o=;
        b=a1KDJkzvUWrcqcncMFqwWDUMXldtSsoQrd23a3VgukrUE6x+njVWsp/bOLG6mSxwYv
         ItPaqjhkwO8Hv0JSNUpSPnx2VbcMxbhV+PuHFGNXnj/KDIZ1uzKPQkSOfK2t6ILESjnc
         OQOmWqjl06YpGEZJAQb70XVLrOZ5puPy2hJ8wXqyDddVhpLRfNDCjXtJ6ETtqcuiSTi7
         mdZfizc2bHk0ICflGT04nFXySY0mvV3IEyPtJkYOHHYXoZG9Wrk4MtigSKQA8h17J81l
         1Eyqzhdh+3ODjRC6Kw15MnY8w/kjvEc4z6iMyn0RVXR6uirPB9pTr0ZGl+lSCMYQsnvr
         XQUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818722; x=1799423522; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+1+qqDOS08gVCHpBLmlfJZ1tyRiCp4mtAAghUgz1xHQ=;
        b=AW/iE8B3ae6vtX2obHLgOwdlfL37FA2y0mpzDOk/ZP7h8XaUPer/hDBhVliHKNVnWp
         IrKCELFJjVvm81NMAxdD0uENrHv9BWtGjtMbVkCbwPkrxP1rgqVpuB/UaacnxSH9h+om
         TNbLImyrk8AdwDcNkzDkkSl6xO1Jrx6/WvoqR/dcYK7BWRFSNHETu/KKw2mEIqU25k4F
         v+rdWO4olcEvAuKZaDgcKw9RnEljzFhiFfdB86SV0FI2he27HUoY0UGdjRxjPRhyffcT
         HX5Hy1tVl7Ed0NKx46jYv8UxmWEIRGgw64C5PPQL1sW9snjoBshbwiFYg7FM43NdahzT
         hMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818722; x=1799423522;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1+qqDOS08gVCHpBLmlfJZ1tyRiCp4mtAAghUgz1xHQ=;
        b=LuYMSMRt/HpA6j1e8WBrf/Coikv6qN45RCCGKD0hdQe9Yz34qR+ZoO7cKfpZ2gOFPJ
         sCQFqCuR+AN9eTQnKxsDtZWTweOcBxeWK7o38L9oyk8Tg4dy9Ty6qiFdaqg+wT6vrOAY
         j7LjCAuo5Q1NmyFI+jSfahYML6y4G0+9hE6E+2vDJOVreGISdiqHOOa/3sWhecP5kAnD
         63ULqQrEdBl0rRlRoRoyaCBmXbdA/BJqyT11R3bb0R3Iikhz9vXL7ZYG22pGG2XlRSJy
         HmsAJ5ZZrDUzIvZx+c60bdAmgzXTEvF4VVx8KA2Tz+i63WVKtSaCB6x/BxDYzBgkVw2b
         55bA==
X-Gm-Message-State: AB4q+uEfPAT5+PYwq+Fe/cm++FDHxw1ENtwWgm2dnav3JH6Ut/SQ4oIZ
	RnJuP3L/1SJjnSbwy3vvJHKOHyLlu2StFYFzJSA8UXfT+wWyKzDcRvXlGEH8EdiYO1Pjs2P3uyO
	ATeLqDGUO19TAzkVP3y65kMLVWcrlmZaiWpesdss=
X-Gm-Gg: AZFdTZe5Cfqrv20/eSpWxs1GeEo3b3o8zL2ucbZmyT+ecof1re1fXVRvv6eTi1XpRts
	oeYlhsUXRFB7KWysq2UYZfCr0wo+v1sbeuNYrLMNfxqEAZNyB5nQCmS+1cahBnQbRPubnaqz86l
	ilH149xjxnJfUN5An8+2D+GxHUC7KbIC/wJWIEyJc2lHfowkAe083xZ9jMyjaZvhsuXJ7XGCR52
	cGMsvHc45a7m4LP+zevqSctWvwzq507j39j8TLqbpUpbCQLb4D8kUDs6q9Z9XQ0GVcuYi4JNJg2
	4WTBmp5KV9T7h3XOWSka9boBQydaWEfERBTKekmMISBAG0eP15lBzNMsId4sEx3WxSFQPEZkWIp
	S/511zRDzxlFuTyg2hh8rO8iRSKaa3bt5yru+SzG8Okn6sLdKTp9KPmWSCfWzzvrWeBGliGpWfP
	+W+h2RZ6ybuvWLioCfhmTq8HfM7TAQHz177yELGSHhm9w=
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id
 a92af1059eb24-1c9b8187e34mr31966833c88.12.1798818721934; Fri, 01 Jan 2027
 07:52:01 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Bhavesh Sharma <bhaveshyt.infinity@gmail.com>
Date: Fri, 1 Jan 2027 21:21:49 +0530
X-Gm-Features: Aa3M54pxHtezilafEkkIJux-Y4zietNBeMqLDFe66iQKAT8OiKKagWsWyhQscRY
Message-ID: <CAOxXYB1aNJ_48Btri-BV3AcnPegtkvL1Vo_NSPi+x__0bfu4=A@mail.gmail.com>
Subject: [PATCH] checkpolicy, semodule_expand: reject trailing junk in -c policyvers
To: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Stephen,

As requested on the GitHub PR, sending the patch inline for review.
GitHub PR: https://github.com/SELinuxProject/selinux/pull/558

checkmodule, checkpolicy and semodule_expand parsed the -c policy
version with strtol(optarg, NULL, 10) and only checked errno and
the numeric range, so a value such as 20junk or 30.9 was silently
accepted as 20 or 30.

Pass an end pointer and reject the value when no digits were
consumed or when anything follows the number, using the existing
"Invalid policyvers specified" error.

Signed-off-by: Bhavesh Sharma <bhaveshyt.infinity@gmail.com>
---
 checkpolicy/checkmodule.c                        | 5 +++--
 checkpolicy/checkpolicy.c                        | 6 ++++--
 semodule-utils/semodule_expand/semodule_expand.c | 5 +++--
 3 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/checkpolicy/checkmodule.c b/checkpolicy/checkmodule.c
index b04c8be..fee7313 100644
--- a/checkpolicy/checkmodule.c
+++ b/checkpolicy/checkmodule.c
@@ -221,9 +221,10 @@ int main(int argc, char **argv)
                        break;
                case 'c': {
                        long int n;
+                       char *endptr;
                        errno = 0;
-                       n = strtol(optarg, NULL, 10);
-                       if (errno) {
+                       n = strtol(optarg, &endptr, 10);
+                       if (errno || endptr == optarg || *endptr != '\0') {
                                fprintf(stderr,
                                        "Invalid policyvers specified: %s\n",
                                        optarg);
diff --git a/checkpolicy/checkpolicy.c b/checkpolicy/checkpolicy.c
index 3f50984..48eab96 100644
--- a/checkpolicy/checkpolicy.c
+++ b/checkpolicy/checkpolicy.c
@@ -495,9 +495,11 @@ int main(int argc, char **argv)
                        break;
                case 'c': {
                        long int n;
+                       char *endptr;
                        errno = 0;
-                       n = strtol(optarg, NULL, 10);
-                       if (errno || n < 1 || n > INT_MAX) {
+                       n = strtol(optarg, &endptr, 10);
+                       if (errno || endptr == optarg || *endptr != '\0' ||
+                           n < 1 || n > INT_MAX) {
                                fprintf(stderr,
                                        "Invalid policyvers specified: %s\n",
                                        optarg);
diff --git a/semodule-utils/semodule_expand/semodule_expand.c
b/semodule-utils/semodule_expand/semodule_expand.c
index 4ce2c8b..90b3e0a 100644
--- a/semodule-utils/semodule_expand/semodule_expand.c
+++ b/semodule-utils/semodule_expand/semodule_expand.c
@@ -53,10 +53,11 @@ int main(int argc, char **argv)
                        return EXIT_SUCCESS;
                case 'c': {
                        long int n;
+                       char *endptr;

                        errno = 0;
-                       n = strtol(optarg, NULL, 10);
-                       if (errno) {
+                       n = strtol(optarg, &endptr, 10);
+                       if (errno || endptr == optarg || *endptr != '\0') {
                                fprintf(stderr,
                                        "%s:  Invalid policyvers
specified: %s\n",
                                        argv[0], optarg);
--
2.43.0
