Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694779;
	b=h/uBoX6Yb2n3gYc7M+nfCBRSrPWCi/ti9e3H/7ja3VOkeOC2WyzH1Ba0D0LLz7Hm93U0
	 hewYtWI0pZyhOTAq84dUBWocMU8ZYokr7wXVy4XDDTT8cioZQMMTl4rKclm9biwPWvsmH
	 An9dY/Z0Hn/P4GGmvUIqtxm3UgHHap3/+zkvZ1wGDEQuN/e7YX+tAzRLMLLpaT9Hk9GKu
	 giZX8DPJB+n1UdDezrdxEm7GtU5nb0dwQOErOv91Ht8YtsolyO+3UHo/AxKHTKLOIAHxc
	 GuX1hWGIsdSzppNV8NIwGu+bdBkS53FqLqNQME8uUVUkVZcg+MGc165loREUTzP5cvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0xycrJAjrugCMfS6HYXCUvRcnE8hfks9hcIZKm0MM/E=;
	b=11zd0iQgFErr8yILQ/jp7Q05Yfd5aUftGYMK6pjCHWAN0PrXeyHbUgWpDzkqKFLN3lER
	 tCR5rlwMtXpGnDpUA2HeNdMJu5jgInf0YgOxpJaeSZbejrw0FHWkWwQF1FGuWVGWN9drK
	 9xwyNPC9mGa4z4xd8mwMeGspCp+yRxIhsH1ZfvMtipJSpb86UJABZ6sfgXbeoq4L2wUmt
	 jxma6NAzfELMtIvphr4PW8Z1HHYB07jeqKiS3jC9he4iV3fthDL046UlsSYBqeOkkhBcv
	 W4c1TgenrNqHaKlFvM8d/PX51+yVXphs6+d5CAcI1loqxCC324IAUhzwqmA9UWMIKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQHwje0I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB79606A31D;
	Tue,  8 Dec 2026 01:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQHwje0I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE9E1F00936;
	Tue,  8 Dec 2026 01:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694779;
	bh=0xycrJAjrugCMfS6HYXCUvRcnE8hfks9hcIZKm0MM/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XQHwje0IczhmNbUBZfU420ONehfWCBC5RyQ97qkvyPb9WZMYRIEi6xl1PtbwT5VdJ
	 9TqmqUWH5vNKoq8KEGmreter7s/7J/nncZZLBDCOy1WkZk7JgGYpJOwghpxk/ajoiE
	 ESSszsWzzxAejpEy3rkHEu+y2rN5J9FGu3+SfnYVZ0Y+bj9C8lVTNqacOsa1Lwh2q+
	 ZSFpyf9fwVLKKM44Av2C/w3Xc9SIc1eMgLO/pEBVP2fpELNgi42qDNnt9zOEKL4ydl
	 teTrNMA9qCFvrEsSnxRdcsolktUgsd+G93m6KNk4SQoIKI5JSWsua+zT3FMVat1JK+
	 CfOelv/GnfTYw==
Message-ID: <sashiko-outbox-255570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 00/21] exec: move sleeping work out of
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-perf-users@vger.kernel.org, selinux@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:52:58 +0000

Sashiko has finished reviewing this 21-patch series:

- Patches 1-3, 6, 7, 11, 13, 16, 17, and 20: no issues found.
- Patch 4 ("perf: look up address filter files without ctx->mute..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("perf: copy ioctl arguments without ctx->mutex held"): 1
  potential issue (1 Low)
- Patch 8 ("selftests/exec: test exec with a task sleeping in a..."): 1
  potential issue (1 Medium)
- Patch 9 ("selftests/exec: test exec with a shared signal table"): 4
  potential issues (1 Medium, 3 Low)
- Patch 10 ("lsm: add security_bprm_revalidate_files()"): 1 potential
  issue (1 Low)
- Patch 12 ("selinux: revalidate inherited files before taking ex..."):
  1 potential issue (1 Medium)
- Patch 14 ("exec: drop exec_update_lock after the credentials ar..."):
  2 potential issues (2 Medium)
- Patch 15 ("exec: switch time namespace after dropping exec_upda..."):
  1 potential issue (1 Medium)
- Patch 18 ("proc: look up map_files vma without exec_update_lock..."):
  1 potential issue (1 Low)
- Patch 19 ("proc: call task_vsize() without exec_update_lock held"): 1
  potential issue (1 Low)
- Patch 21 ("selftests/exec: test when a vfork() parent is woken up"): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 4, 5,
8-10, 12, 14, 15, 18, 19, and 21.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org
