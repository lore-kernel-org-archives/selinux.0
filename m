Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492048;
	b=Q9ZDsdJMra4+3V0XD6ApIjLrjakc9bkkgJAdjsAA9uax0tencZwv6moZi2ZLVVAk75av
	 lQt9wkKcVkU1+mO2sRBPgbbMPyIZGDDilBcHnNk4tANPGbvLToJh6gzc56rZJU7NAtazg
	 uRqmat4lU24S7JYfuORq4sWVnoMjei/1r4u4mGFzlnvVQB0Vb9VwhcthWGO501uXSLrvK
	 QQhE/qJt0JyA7WMQvFGMdj9L8pMgji97o4dX9ALiyWNIHQmXkT/cpRaTOz/vUc0vgRIY9
	 lJt/rOK3ddB1BjKewPG0awd14A0TtC60oBtnaKmd/RhybsS5OtxRMHpnDI3yOH1sr0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DCi2yd2ptD7l09QFv93TVAOxASq8HzDfQxxrtW8uWIw=;
	b=o7iGZiyh4nCxwy/ypHOOj1AKtbG4ZJyeNbfyrol0RBKI7mhl970RZXC+9uLmq4hQtfWR
	 MbM1Oe0GPbuiD7MjKxoZDGBfUqYFXpZDGg68e0QboPMvNpZyKM+dfoUfMM1yq8IjO4ta0
	 L9fMt60u/eQWfV1OuoU3gbt+eiP/cR4Z0mdWy6vdoNQ0jNr06qCU6/MKSd0v6g1MSujjH
	 TkQ3B6WviI6objPubHIP3uwPUWwAbkMbfOapH8uhsE0Qez/tILZdO3X37xXDwHt4ad1wn
	 wBRektmUAARrEVqXbhqqvtSAQZhdDxTr03UhzDeFo0t8vCLLUawI/FI+tlixpd5fMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPvNPBD2;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945C7606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945C7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPvNPBD2
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-954596b8e8cso609873485a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492047; x=1799096847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DCi2yd2ptD7l09QFv93TVAOxASq8HzDfQxxrtW8uWIw=;
        b=TPvNPBD2GjkScsHAsoP/TZEf2AeSWhuHFZ4c1SnF8EnVMSSF6BvTPhagSDkmmerXv2
         EW7rIYpeZgGUywD8WLS9KgBXLYQ0nsaqC7autO2MrqkhBOygdlvBUxxvwctmnzbF4ul0
         SuwTbTWOEVB/4mrl5Uy9AUKYsbcO74T4VrQaACtrghCPkxB4gKby/Eswa2PO6nEL6b4W
         kEblxrLaMGL1pOdjPgyTdRsB3Gwyk8hJOue/VKz3eZUzV6AQxzygufDM5NfbrECS8Jcs
         ClBJfCBqcusODsLYK+uJtyV9YMXnSk6H2B+UX0UFGkyJ4Wy7x8gdLZlxPIr1qUvwBGwU
         Mccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492047; x=1799096847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DCi2yd2ptD7l09QFv93TVAOxASq8HzDfQxxrtW8uWIw=;
        b=KXVnZt4/jdSjRlk6h6WcVwhpQEXTejJNz+2WKDosw+CWm64reJvupoEJJE+LIBUZG8
         Ur2qljiW6DjzYrspySaYuXFL+yxwKtS+ExOuBIRlF2mWAys5+a812ag2znooNZM4FHi6
         XULlsCZ5IGWCVTuJHRCA6Hr0k092U30c5J6PW43pJ0kOzcEhC9Yt5C6HQwniEYSAe2EK
         6ZoS4BqaZgAph3Ah188tloTkGVHuGPrRjsm4Sn9FiLE0gW4HJr4GkPM6tK0Ff0y2Dbtm
         gEZd2pAAJ3DX5Rpgu7stYTx/0tjDNPW/tXhh5Mk0zRpuGewyf+zAUqW7TCZdIMMVHNtr
         D6Dw==
X-Gm-Message-State: AB4q+uHokL7C2cfByg7CaqyMiMWtlKDnFKIOO3dafJmoF/S9gk/kwZIx
	HTgaazCNVpQtbXRBRiFQ/Z3baohnY3tP7ni2DsWwfPOp7xvdhtEmckonJkXuyWsm
X-Gm-Gg: AZFdTZeCQf9KrMKBg+U1K6+K+MQw+lEZ78lR6Q7yF9RZElCuPFqkBqdPV7j54ocRIap
	tcv4NfC4upsRBDUPHQaqwKkLssUeyGem2RcTdn5pLnpS/cyY8wVl2sOMLC0Z7+L0ts8ifaheXax
	NZCluHvtC/1xJJhrNIsNZOrkE1KXsYBq/SW4N9+ygfE22bZJwJL1+7RSZs3x0S3PBTYvY6lUQ+T
	I3IncbLZJDCmYj7ZIGVAeqppzvMUYz8gKrIRqlfvpKEH6DfvOG+W5tPwZ/4W1eFu5+eiM3+2JUP
	bjFv8fzfzs0xO5D/Cjj5QLRlmvl2y1g0/B8GVkD7l4xzvIbFZokOOmzm4+kW+MROItLOPUPJsuq
	xt6jjyreJaYkrERA14ScfXC158gJgXHkDf8TYM10dhtZpZTRNr9DLNyx0vRFRUAVHPKk9Sv8wPn
	TmUG5KnBQtCoq3i7IUtzlz5H+CDvOcntRm/kE3pPhnP+SuLkTxkSK/68NbbFX2NJnbx5EnFUYFl
	LCttiJ/+XtvEPicoTzTu/Qr5WYDpvs/WZ7VXobItQiGgv7X4ykq5DCdnEqhL+SZ7+1VtBMePIw6
	qDZPPL/FodoyRBN/xDzCiHV+y84kKUGG9m5usvoMnoDZMwqsDZqxFrCr79mZ7S5ml/0ecn6CeeA
	ywnO5heAZYgo8wKAHBmKXabcs388wBLFj2OSayui0ETJH39HO0p3SsttfURyZaggA11Gk2kmga6
	qkV2J/omAIzFyIolehYry7gsyYuxEcc3/ZQbT56hWlTHQ3VAFRwUAG1yInitsQAbqAT6q9FrltU
	9AbAlaVxFa9Q59DjQ==
X-Received: by 2002:a05:620a:45aa:b0:94c:9b36:73c6 with SMTP id af79cd13be357-9562c6c824fmr3911756085a.36.1798492046681;
        Mon, 28 Dec 2026 13:07:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 028/423] libselinux: document that getseuser() needs to search the logins directory
Date: Mon, 28 Dec 2026 15:59:39 -0500
Message-ID: <20261228210648.3758819-28-stephen.smalley.work@gmail.com>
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

Since 0c101bfe6500 getseuser() fails if logins/<user> cannot be opened
for a reason other than that it does not exist. Opening it also fails
with EACCES if the caller may not search the logins directory, where
nothing is known about the file. selinux_policy_fopen() then still
looks in the logins directory of the other policy root, and a file for
the user that can be read there is used. A caller without that
permission got the mapping from seusers for every other user before,
and gets an error for them now. service_seusers(5) only speaks of a
file that exists.

Say so there, with the file of the other policy root as the case that
still works and is not the fallback to seusers, and that a caller needs
the permission. In the policy of Fedora (selinux-policy 45.24) the
domains of the login programs, of crond and of init have it.

Fixes: 0c101bfe6500 ("libselinux: fail getseuser() when logins/<user> cannot be read")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/service_seusers.5 | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/libselinux/man/man5/service_seusers.5 b/libselinux/man/man5/service_seusers.5
index 42cec82ca603..4b92ca553a55 100644
--- a/libselinux/man/man5/service_seusers.5
+++ b/libselinux/man/man5/service_seusers.5
@@ -21,6 +21,10 @@ Where \fI{SELINUXTYPE}\fR is the entry from the selinux configuration file \fIco
 .BR getseuser "(3) reads this file to map services to an SELinux user. "
 If there is no file for the user, or it has no entry for the service and none for \fB*\fR, the mapping is taken from the \fIseusers\fR file (see \fBseusers\fR(5)).
 If the file exists but cannot be opened or read, \fBgetseuser\fR fails instead, unless the entry for the service was read before the error.
+This includes a \fIlogins\fR directory that the caller is not permitted to search: it is then not known whether there is a file for the user.
+A file for the user that can be read in the \fIlogins\fR directory of the other policy root, by default \fI/usr/lib/selinux/{SELINUXTYPE}/logins\fR, is used then.
+If there is none, \fBgetseuser\fR fails with \fBEACCES\fR, also for a user that has no file in either directory: unlike for a file that is known to be missing, the mapping is not taken from the \fIseusers\fR file.
+A program that calls \fBgetseuser\fR, such as a login program that uses \fBpam_selinux\fR(8), therefore needs permission to search that directory, and to read the files in it.
 .
 .SH "FILE FORMAT"
 Each line within the \fIusername\fR file is formatted as follows with each component separated by a colon:
-- 
2.56.1

