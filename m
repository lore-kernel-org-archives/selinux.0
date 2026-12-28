Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492140;
	b=EPFP0r2kwGXpcrOFl5D3Yhg9sxqMb4qwGMZNwoS6m1/Un7Tyky4vYCXtZhi3R048pygu
	 WNNSBdsTkPAjPxyqurbxGwXZqcqLmOkn4e+FFg335nN3sEVkdT8wmO327bg/glXcTqGvw
	 GkXKzXOTPdpJ4NxK3PnWVszyesBCkfhmSnHQjSY/YF0xUBbzMFKo1do7hPWhg+PRYUO46
	 AWZW0DxOinMkORT2RMkreQTGMnO6WP/1HAf2UDGZtXWdawldPlZfjFriqgw2e6Gh8Fv2E
	 lr/OSMF1vT4PswpSdPV1dGe7uUZAobUd0EQ2aVO94g0Lf4/68HPa3zjx1sfHxtdNCHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bCokY5P8Mmjwe3RA7grHAOOMudE0N+GsEyhHFWGIo94=;
	b=zXptwJW5V2lv343pusVKwl4eYH8K0s4zCLm9cnnhKC5Z1odd9n/d6dTZfdy6CPtvgqrg
	 Q11NgySKj0N/CLaYO8WGTy18cei4TVVS3gDuSbepSPpeTl5qsIsC56OV5ywdLO+98YTJm
	 rmosbtwzo+3sBht4FK2Ay7+VONvMjghwej8wN2niYpqS44xQL0kmzyFK6sCD/lcGn4Z5B
	 v+AK/uMJgtzmLsH1k3WfyMqfWjUiQSlXPQU9d4sv56RVRWn20CviqjpasORL278D69jkC
	 gfep5lShQl9RnHMuArrCG3eDt5aWjvYvcn5PDxvqdkLuSxsP29uLILP5h2F4ImISQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qabwfNlG;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2503C606A68F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2503C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qabwfNlG
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9524f0aecfdso711660685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492139; x=1799096939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCokY5P8Mmjwe3RA7grHAOOMudE0N+GsEyhHFWGIo94=;
        b=qabwfNlGxxgX6IrRpQo0CrNMlSXPeDJoNhEGBzBvNmY2ebm1JsFF8mWo1HRDQrAVwc
         dS+kA8Dxx7auQuROu0hJgw2az+y7pKJX7J7ztxvu4Fe0AAx+3hrsudY4aSkEUWpQBDup
         GRniI8bFzk9cB18Th5yZKWaEVdj0oEBf9UzzlHDi7tO0k8Rx6yBhVpuFDbHz25pUhvV3
         K65yLa4HVL7IDGnszU0ZHdiuPXEscp+bA3p3AQvDo0PUpitzLD25FXNlNyObAR9Ypzq0
         VpBW3/Mt+fYxLPllctXRHm2RkbOo5JLkd938WgsVcL9ZJkyHqQQlKzK3D0AFEq2UQ4fJ
         DTSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492139; x=1799096939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bCokY5P8Mmjwe3RA7grHAOOMudE0N+GsEyhHFWGIo94=;
        b=gEAmEjgQ3OvcHbJoE2wDYQpk3uOJcCQV8jKWnUCN1X8uYP58MhaIeIiBF5zicTjglx
         MeZI7jU1ezr1rvHh5DrX3w06QVUEyvUaFjwBzkfhvqjay97de+pLNYSoaocgur6rl4I3
         Uw3spLogiPNTEnPgGsBEoHtc8EKs4pbad1BtoAd+YQk92316XqiwCA1ewyuh5E1GkjOy
         YCXml6gEdRipq45kYlzvtd9IvLC2Uazqg+n2Av4qOZm9nBz8BT+Z8vToLZmEcSSuL/nA
         m/UAdrHOUE9zw4cZZ7ssg3t3p7mNX0mr+ESF9XDrFa0jKbORMt72jQ8Cdng4maa6vFw9
         dq9w==
X-Gm-Message-State: AB4q+uH8NxNK0PafbPXsfEToS+uRTu6CR285I8kzqDusOiW8P0Pnucdc
	EUW57TBJsmVgqt+WHn+4GbBgRJ/z2le75hFjQ7H/UG2uzv0BTRhixgQzNK8C8L8N
X-Gm-Gg: AZFdTZd5SY/QRqxnVR56+okn2eVWRousfqatTj3tZLCmCT/KLP+8eyFH6CAohNR06zk
	ZAiHh8cjWZQf25qffliBnAJgH0LEskEdRi7T/CtgYZmshfV9AgKNl7cJh19JsSBMoQ8ZASvfCJf
	N3hWndSMZaQ+TeF7uzUpqOTQE74pkYW+xH8xlnKfprDU0N1gNjnSUChiz7iFtWlmjxxnZk5H4ly
	QE+tvztq1vzGMS6DMv+yIloaTN2OfWGrw2oY1HUbOUW8po6YUJDQ0zxt97iGRI4lTmX3mt9Ju6n
	yaOqtr0EORQ6HrZfYd+f7fyMRr6rDDveHCcjGhcNV+utF++j06L21KsEd4BW9G6lS03YFSZs5yr
	PPP33JtqcBrsWU1wM5jm6c5wFIq5NKX0kOhtQOurcVtR1vKvsg8e8Ggo2tRJVsrAhaJ4/+94Oei
	ylhUnZSuYdunmI0ZvHNUPT60hOPgFbkWxxiu+sQvdZj3Gg6nSx+1bO3+xAJgpfwmJbxxzEyM1NS
	oGUeV+C+ZG3WTXjEBhhJ3n2WG+suuIBZuewiQ6A70bHrimzANR/tEj6IhNOc5NE2Ph4i6aP8rVx
	vh1OeqpG48dAJ6C1yPUrvsQfQiMRlTfLoXYJsg+RZzVF9RA+5f+DZLdaAabNTvsqNC8l+32kIhc
	FPISoACafNhoEV20nuIssQmGfNpdwik/O17DZVW9L07fcBEZN6WffeIeNtRl0yf0mHIZG/kRvVk
	71HDPDlwL833NbZRhta5hU6juhjkeOYkTs4XjmJTZ/6ZmGsWIBw6pGXTHkTH0X4YLfdKMA
X-Received: by 2002:a05:620a:46a5:b0:93f:3e45:a419 with SMTP id af79cd13be357-9562c7c7f11mr3953164985a.38.1798492139264;
        Mon, 28 Dec 2026 13:08:59 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 183/423] restorecon, setfiles: document what -D skips after a partial run
Date: Mon, 28 Dec 2026 16:02:14 -0500
Message-ID: <20261228210648.3758819-183-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

A run with -D stores the digest of a directory also when it has left
something below it unchecked without an error: a directory that was
excluded with -e, another file system, a file with more than one link
with -j, or a file on a read-only file system.  A later run with -D
finds the digest and skips the directory with everything below it,
so the files that the earlier run left out keep their labels, also
after the file contexts have changed.

Say so in the manual pages, with the way to have everything checked:
-D -I.  The code is not changed.

Reference: ANT-2026-U9F5AOIT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/setfiles/restorecon.8 | 18 ++++++++++++++++++
 policycoreutils/setfiles/setfiles.8   | 19 +++++++++++++++++++
 2 files changed, 37 insertions(+)

diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index caa532bc41a7..982290818237 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -292,6 +292,24 @@ longer describes the labels. Use
 .B \-D \-I
 to check all the labels and to bring the digests up to date.
 .sp
+A run with
+.B \-D
+also stores the digest of a directory when it has left something below it
+unchecked:
+a directory excluded with
+.BR \-e ,
+another file system with
+.BR \-x ,
+a file with more than one link with
+.BR \-j ,
+or a file on a read-only file system.
+A later run with
+.B \-D
+that finds the digest skips the directory with all that is below it, so what
+the earlier run left out is not checked then either. Add
+.B \-I
+to that run to have everything checked.
+.sp
 The
 .B \-I
 option will ignore the SHA1 digest from each directory specified in
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index 71ab1841a896..541f47b4583f 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -375,6 +375,25 @@ longer describes the labels. Use
 .B \-D \-I
 to check all the labels and to bring the digests up to date.
 .sp
+A run with
+.B \-D
+also stores the digest of a directory when it has left something below it
+unchecked:
+a directory excluded with
+.BR \-e ,
+another file system, which
+.B setfiles
+does not enter,
+a file with more than one link with
+.BR \-j ,
+or a file on a read-only file system.
+A later run with
+.B \-D
+that finds the digest skips the directory with all that is below it, so what
+the earlier run left out is not checked then either. Add
+.B \-I
+to that run to have everything checked.
+.sp
 The
 .B \-I
 option will ignore the SHA1 digest from each directory specified in
-- 
2.56.1

