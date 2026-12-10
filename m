Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920789;
	b=3gbXiJNw2IRahxypJ8wTelY1bKHgB00kafVdULyvcD8yGYeHvjbBVMZIVqTRJB6/azQz
	 UaVWEmeGkBjNubrkFHBLuXitJ/4hdduHyarpgpWk2s08yey7Gf6c87SEQQTwD5LMwxUz8
	 6Nut0Jbr+sQMIDQ7dF0uEwMk1s9T79blkyp/nMN8YE5iLEcP1ZQBs6tMogrsu5UcpAltP
	 +VsKgCtIyN7tjYNriNnoK9F+a2zBI0SxYN2ucPG1sFjOWBl60e/emE8412aOQpV9xqQOt
	 gtLJtpi0Hs9YLj1xIAD3V+UW8pEsFc6dEyTCY/eJ83jC/qsjvnVZxA8jUVDhHsEwlJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fatG/ZqCK0W4gY9xGATv06K0lyD3Mjq5q3v1i0GKQ70=;
	b=Wv2EOK/+2gpUjSO8pW8pAF1rIeQoviO0IK5d9TS50cjOGEPP5rbki4DjQf0dAK4V8ZV5
	 azeYy5mQkzsq7CBlpvShK+oqGNHRRZuce/hYm0XjF7F1qiGB3EK2TPSZhiiUomoSdajFl
	 M4e5QVE1HuVBjFZtfIEITbmifGOoFRx91ghLEBtHanDaENhQeBU/HESKftnd5MkhIIH7S
	 cZkE0VdQh0jlQUYqFisiD3H53tfDI+NIv2sN0D5mpUPz4HHx3UItpwyfxPp2oUnTfZGyh
	 xhhGGIxGVafHkevNNbcxuYNO4dMxzG1dX/MzV6E96kGJWlSoZY3cslM8bDVq+xDH2LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACZrpxBe;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016E8606A684
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016E8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACZrpxBe
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91c847584b8so103056d6.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920788; x=1797525588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fatG/ZqCK0W4gY9xGATv06K0lyD3Mjq5q3v1i0GKQ70=;
        b=ACZrpxBemf13JSGZLmDmnz5YAEaRWXk42Ve5I6Zr/Wk8jhTDFTF85Dd7aAeOFqITVh
         sTYKJvEiFytfdHrrxD8vj6QmFXfpLI75SoLk0LBmoR9oOq4d8mAQ2cA7svOHX8g6wLTY
         AEvg7KT0yDRH//pIvyA9r9TmT3wDbsUjyC/3Mv6mNpwwfGPQSdVCqSQZrUQAvMnlkqX+
         QuG9KeUxpMNNxLeSiOVK1tu6FaPJjDC9KmDGe045xz0lB5jFUrv3iWNUNVeX9nIUys/i
         yKBFoZc/d826szWto1/3wBrQVHnrkU16kVlZwsP8wYhr1oKK1ghkh4InWUMxbdEeQKbR
         2iXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920788; x=1797525588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fatG/ZqCK0W4gY9xGATv06K0lyD3Mjq5q3v1i0GKQ70=;
        b=FGBb2ql70TNUsn8Qr0eAtu+SXNxoQJTmYcIePnb1TIfqsI4Yp2jmYi8mGTUyfyt4FA
         jEeA09bz/HtIWKhFqKwwvj7FLuEX7vSlXsQOxtOV3+zFdLt29rEDvKAu6BxL9Q3E4A55
         w/bBGA5ljx5AKbUWyYi2qpovvfJu6dV9lUAU/iMH+RCDzMEG63/9I+LCH4kkCMMcTvQG
         qbwGzd0NLFE7Za/CtzziStlTFaBXuXPlsWjUKNI1Ocfu0jjqU6RcW9wMBj2vurZHFLWU
         HAc9jzJgScInJRvOegGmtaSSUqbaOZuCqcYYkA2Nxn4GP7S32k8yiNfJHDhKVrSVM3j3
         i+hg==
X-Gm-Message-State: AB4q+uG60MsjC9LihM8OYtiBvrtKUdZDIgwBmk94jk2S7Das/sxEOszJ
	K7U7w35wi0H2E10EmLk81zyoNcqPiaQKHU8X8KxbMNIxQ/+QFX6f3W0cwOLmdkfP
X-Gm-Gg: AZFdTZc+MLtl0XYFiWW86rK65BVYVT9abLxgD545P7RFqBBZgEPdrFDWs3KutxYvTE2
	A8X96ZgC3NgcWwlhp8pI/TkTbkAdrL00anbPNWE/kYgRD2IlMugJ9xFAVg7EqWczOJwn9MYk0Lb
	aQuC8qCnK7yUf7AOuxU4437poTlIkH4Ew9Wg8trcKKne97Ebb88fFznlBweF/lmUEGa8YDtkPAt
	dRsqJLNQrriC7jVqQONv6SQgNQ9gEzddS6eub0L5KX/g3kAQf4q2EUiX+s6CbtAuDAeKKOw84yB
	LTAAPmhB6hL+g+BXE4dkZG3CCE8yCvqYRTCFc7kmc4dlyGAVEelFl94ZWnTLCyGHOVTr7T3DiXu
	79IYzPBB6TCiqMizySzmlketJliCbYp3NkS1B7Ws31uGMmnq/EZwGQJJUW5hlSQgddnG1dY7W0V
	kdOBmBDgL48QDQIzMB5CSVcjcg30G5h4FJub9KqZLnpQwjAiTMZ6HfkuSCu3b3eKc4SILJq2kkq
	+fhB/iw7M8VHI4hmNbxVqZtV3NFYqEOWkszWbrStwEd+nYwntIl2G2/YIjMpWOgw1jjXkOrCFtC
	VVYfwCp6cOxGaRXxX2siOg8K7WtHpobaEqHUbNL/kYzqQzhiZwZiTo6YcqVdPpo3UReCWr0pLr4
	/ZMkzKhWyMTbAbadVyj6hPw79tPnBt4ZyrKsWFAoWJ+OvG5POjoludi0OdVXFAZjmUMT4WpIm1w
	+w1IGnz/HaHK+cDsaTfNTGgexAfjfj5kDsoaF6nSrWZgKYsqup3IOJdkaCE8MHVrm2UA==
X-Received: by 2002:a05:6214:5d0c:b0:920:f523:a79d with SMTP id 6a1803df08f44-923d267183dmr54603206d6.12.1796920781676;
        Thu, 10 Dec 2026 08:39:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 10/35] libselinux: skip a subtree if its stale digest cannot be removed
Date: Thu, 10 Dec 2026 11:38:54 -0500
Message-ID: <20261210163920.26034-10-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Handle digest removal failures as traversal errors before relabeling the
directory or descending into it. Preserve the removal errno and honor
the existing count and abort modes.

Reference: ANT-2026-H5JTK74F
---
 libselinux/src/selinux_restorecon.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 2689579bf781..59a15cd93033 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1509,10 +1509,17 @@ static void *selinux_restorecon_thread(void *arg)
 			    fremovexattr(rd_fd,
 					 RESTORECON_PARTIAL_MATCH_DIGEST) < 0 &&
 			    errno != ENODATA) {
+				int saved_errno = errno;
 				selinux_log(
 					SELINUX_ERROR,
 					"Could not remove digest on %s: %m\n",
 					ent_path);
+				close(ent_fd);
+				close(rd_fd);
+				prune_pathbuf(state);
+				if (note_walk_error(state, saved_errno))
+					goto unlock;
+				continue;
 			}
 
 			if (descend) {
-- 
2.56.1

