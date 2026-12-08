Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758268;
	b=T2i9oZAa1Fzaw5D3RW9WAoRKrfpF4uKLTnqv38y1BvNfUPAbEMTfRu5nfWT3Y43TFjRv
	 iR/vc/Lh4f8npVMTAn47y/bxR6BN8sUa43ruRr1/qWkW5iS5a2V0hl+DPL0EF3sYTd3dh
	 sr4DMRRLyV4VLYeWUt8AFCU6MkKPnzoabMeQTAX4ss0GzGFy0AemvFsA50hTw2g475HrY
	 WaR3Z7hAzZpWy1YoJvUfxOvT+hhBysM/Uv9e6Fh+sBoGecMa6PQbqRueyLH0YSZ9sNcm5
	 43Ik4UC5Z8SOT4LZZ6FaiJOxooVm6mFSJe3AkDrBoRqVBddriwaDwQPHwvqOotI4brQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVpXeg3AYjA/388d8piv/G3+OcuwvGAM2q1889qtvp4=;
	b=1C5BLPo0sI2rb+cZci6ctxaKFBEsqX6dP68S/B4v7rQUakLFtAng8ij2AiIsBG+Zs9aW
	 ifYs4VnDfcahjvxYfZe37zPksBoK9jq5HPvatTf07Jhpx9OAsQnobJPjhwTti2IOoQTgQ
	 9kqOEVINWhGJLYtNAfVHQEx8aGGA2fDrsMb+pLqIznX+pizykqOfKwzJPM9aLNGV6Ktyl
	 xRghkWKggiGMntCHeirsKBwu+UQcKF8BkhSDY0NHLCBNWSgRet5hjq6QmDQnUBjKsWP0Y
	 7T2VuB0SZJZSCfHU7De9hWy1FItuub4+deq2oV/sYS1z0WvUcA57pxYb4y1QTMS1/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svsz9kfd;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E724F606A32D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E724F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svsz9kfd
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so23251985a.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758267; x=1797363067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVpXeg3AYjA/388d8piv/G3+OcuwvGAM2q1889qtvp4=;
        b=svsz9kfdCi99i/2jBhgH3DDdM/1frwon/oqdYaLqHzaPyayGM3vP6WNV9XOu63q3L/
         WSEYF1Zi2iTTujSnO+cqm4WVyHRT5kZfZq+j6YnS6mqhs4upDxVACsKQLz4HlR2lNpxS
         e+kyE93iawglbtkuOgCC68rYReWKdtgMO29llYFiLcMkIoHwfwtNfnIa2HJ2T/X08XHP
         IxztNcjcHpYnQPPD8dPMo2y+hwEjwlEEfi4Rvxd9x2YjJcYP3xQwdlFsHIwroKd4F+8g
         XiR1ANqK6yvfRjV9s4B1oZUpamJygT2pr2LcaFOg+dM0Ar2Y2rBhnULjhmoPVjyDfi7F
         wBWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758267; x=1797363067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVpXeg3AYjA/388d8piv/G3+OcuwvGAM2q1889qtvp4=;
        b=rAeorS4kUuAaR6ry2+15cSzYf62oKclrW2NGKpSed5uNruQlFgUpbJaYdZ697xvcXU
         1QidMdBMdySu66WH5RQ38URh0g8E/i+cO6wUxLrcBRoS02I1PB1l6hne3g6A1ODLYs6t
         VVmczpCQMcFR0WkrEZ8xG17TVCrKBUxIFZ0UEATGFZLC/akeV5e/8/xsSWK+S9oJciHA
         0myu1r2ULXIxHwRRBQAPEg4avu8rBHCE+2+YBaRdVDuHnq24ZmeipFhLJFoLJ27A+SMi
         RHL0NRhCZAWMJXPen+SsGpsOrvr69NTG1SuWyohcwCIC0UTIzzgEDJG2AYhcMm066O+q
         Y3yg==
X-Gm-Message-State: APuU4Z+Qcwqz45sMYvkt0k9Qm3z6pTfyI79wYnAk5Iqw+TL4mR01QmW8
	snY0xqcZDICHq2WOeRAAp9oYzyYzxAzPWpFuWEEAwfGVcbZkYfouocypmscNc52I
X-Gm-Gg: AZFdTZcPHME7m7CJV35iPwb+jH/JMRhYXyiU4F/Qpv06YjdC2ZhathAy1NfMieH3Tvo
	TR3IZavqTWXkdDgU1St3j4ijDD/drc+51yYU1PbcEb66O219T9PmguGdHcl/Q5aDUwxdasvXCqF
	PNxzBCtigi4HxyP7V4KOMH0se9UOliCC2Et4TyajxK4rSzIBOcp0CsRCmE3tlMCIW7n4re+nIZV
	9VNarK/GLDojjxHDS/KIy4Q8ASkOl2diTXDW2mUweE17D2CPLpOq47yYQ//0pfom+MLc4CwO98h
	n8S3hFUhVzl146c+hu0bvoU0USwsZZ5osNHPKzG55W7a6Q1lBtKhthubN4N+0zY8Bm6pCOhebos
	//7/v4LMdZ40EXqSxmMVDZpjuS0kJ1FgMeWIqkN3ZUyE4CzvvZVsm0aCRVKZLpLHdT2fVDyvyRo
	8Ml4guN+jImL9qBm/qlxlORX93J2QDPLLlEuiVXIXb1Sd5RGfn4vDfpJTsn2usY4AtbimITQqZx
	gZfBs/NWsYKe/wBnt+Kivf3v6CfGcuxom6A7wqzKmTLdpTiDyhk6QN79KjaIeUCvQtZ85pJHLv6
	DubrFgqypQzVBeVcbQQrdT3ccwHxb737Q1CibfPJqZNm48hPtwXDZQcHFgs53ozjasOOxq+R3p2
	Zi4g9kB32hYCwfhCf62Fw5Y7Fr0Fk9X2syawMbF7Pgf1+4XSuPKrHjA/Gzs4tyDul1qqDatsf0h
	hV4xh014fnkZ11Ojcad6zAh0vF7mz9jz63wkza6E/JeQmdGQ==
X-Received: by 2002:a05:620a:4895:b0:949:a139:2f26 with SMTP id af79cd13be357-94ac2cc8db3mr110712585a.7.1796758266737;
        Tue, 08 Dec 2026 11:31:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebe5dsm972485a.7.2026.12.08.11.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:31:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] newrole: keep the saved tty contexts raw in relabel_tty() and restore_tty_label() so restoring the label needs no mcstransd
Date: Tue,  8 Dec 2026 14:30:52 -0500
Message-ID: <20261208193052.31243-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208193052.31243-1-stephen.smalley.work@gmail.com>
References: <20261208193052.31243-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-SVY1H0FY
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index acfc25d5..b0c7e6bf 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -748,7 +748,8 @@ static inline int send_audit_message(int success __attribute__((unused)),
 /**
  * This function attempts to relabel the tty. If this function fails, then
  * the fd is closed, the contexts are free'd and -1 is returned. On success,
- * a valid fd is returned and tty_context and new_tty_context are set.
+ * a valid fd is returned and tty_context and new_tty_context are set to raw
+ * contexts, so that restoring the label does not depend on mcstransd.
  *
  * This function will not fail if it can not relabel the tty when selinux is
  * in permissive mode.
@@ -760,6 +761,7 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 	int fd, rc;
 	char *tty_con = NULL;
 	char *new_tty_con = NULL;
+	char *raw_context = NULL;
 
 	if (!ttyn)
 		return 0;
@@ -785,7 +787,7 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 		return rc;
 	}
 
-	if (fgetfilecon(fd, &tty_con) < 0) {
+	if (fgetfilecon_raw(fd, &tty_con) < 0) {
 		fprintf(stderr,
 			_("%s!  Could not get current context "
 			  "for %s, not relabeling tty.\n"),
@@ -795,9 +797,10 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 	}
 
 	if (tty_con &&
-	    (security_compute_relabel(new_context, tty_con,
-				      string_to_security_class("chr_file"),
-				      &new_tty_con) < 0)) {
+	    (selinux_trans_to_raw_context(new_context, &raw_context) < 0 ||
+	     security_compute_relabel_raw(raw_context, tty_con,
+					  string_to_security_class("chr_file"),
+					  &new_tty_con) < 0)) {
 		fprintf(stderr,
 			_("%s!  Could not get new context for %s, "
 			  "not relabeling tty.\n"),
@@ -807,7 +810,7 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 	}
 
 	if (new_tty_con)
-		if (fsetfilecon(fd, new_tty_con) < 0) {
+		if (fsetfilecon_raw(fd, new_tty_con) < 0) {
 			fprintf(stderr,
 				_("%s!  Could not set new context for %s\n"),
 				enforcing ? "Error" : "Warning", ttyn);
@@ -817,11 +820,13 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 				goto close_fd;
 		}
 
+	freecon(raw_context);
 	*tty_context = tty_con;
 	*new_tty_context = new_tty_con;
 	return fd;
 
 close_fd:
+	freecon(raw_context);
 	freecon(tty_con);
 	close(fd);
 	return -1;
@@ -831,8 +836,8 @@ close_fd:
  * This function attempts to revert the relabeling done to the tty.
  * fd   - referencing the opened ttyn
  * ttyn - name of tty to restore
- * tty_context     - original context of the tty
- * new_tty_context - context tty was relabeled to
+ * tty_context     - original raw context of the tty
+ * new_tty_context - raw context tty was relabeled to
  *
  * Returns zero on success, non-zero otherwise
  */
@@ -852,7 +857,7 @@ static int restore_tty_label(int fd, const char *ttyn, const char *tty_context,
 		goto skip_relabel;
 
 	/* Verify that the tty still has the context set by newrole. */
-	if ((rc = fgetfilecon(fd, &chk_tty_context)) < 0) {
+	if ((rc = fgetfilecon_raw(fd, &chk_tty_context)) < 0) {
 		fprintf(stderr, "Could not fgetfilecon %s.\n", ttyn);
 		goto skip_relabel;
 	}
@@ -862,7 +867,7 @@ static int restore_tty_label(int fd, const char *ttyn, const char *tty_context,
 		goto skip_relabel;
 	}
 
-	if ((rc = fsetfilecon(fd, tty_context)) < 0)
+	if ((rc = fsetfilecon_raw(fd, tty_context)) < 0)
 		fprintf(stderr,
 			_("Warning! Could not restore context for %s\n"), ttyn);
 skip_relabel:
-- 
2.56.1

