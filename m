Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797366129;
	b=4krKFOnNH1JTJksLwcN8DUtOXpXnh/TalLMrmxcXI9SEVlWXXWC+xYLAR5GbNRmkREQe
	 AoNiGwEC8EL7Freuj1g68Qx91klHpPsG8LTUfzVRDLelU0yDh+o4Ieq2fEdbq4V4w5UgD
	 pK/xoNc43FUZsHqYWTjj452+nHdrVTTK3U2kVDz/ilyXR5aCKS6dYd3K7Dyny1V14HBep
	 ZIK3pz49Rpwod4Qm8LupQvnXrhrI68i/0VhMorUFaKht/KgxugM0ogZn3w79sgiU2rPZD
	 xzQEAQkP50/JUyDKTpFgvyOQ+KiUzjsbtT0+B0iQl6p0njqpelu1wQie6SFU5jQPuNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sQPQXAwzozQvEvTfNo94D8pnNX14ze7bY6pXZIivc3g=;
	b=3K2p5vWGu97ib7V1AeVsqOoiR5jvDRzVqq00SQT++FZ7M24DNV+yy146xyHPWmRWzaVp
	 6+ugx0cBRM0oA9kw4glkiPDO429icgsc7OpeGVIxUQQVA9XmNgKVqdFFBSm7/nVJGZbkj
	 J9qQsn/gqiypRhODslV1K2C7tdplp2csLzKfKopeg5SGOs/2IeV6TRhro47L0l8WFJlii
	 yvmrbzWjWt08paaH/DvNxVUcPvhyn5lVqRQD4cWyc+EtSwliVEM4OWG5TCVABFmomy4M0
	 /TDpAfMRGZ/i7/BteUkQj8hr70mGOrSsNbQCdnlC+HP9ASKeu2HMDfclBw3agZ6lDlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlRycz8G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB855606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB855606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlRycz8G
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b595601695so13945327b3.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:22:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366128; cv=none;
        d=google.com; s=arc-20260327;
        b=FkdXJ6DTrCN9Ps24y0KJCMi5+8XKaQkGhAHnM1O1h61VA43ay5tzNLaqgX9qul4f2R
         V+xSo5ZqIAurBSJdNFohjJz9LSurCRChZeKqKFzm0MEWq/zDSkUW/qI2ebijo7Gc0Fm9
         nAXOklCF41r1mv+yj3z3T5nuvQSgCQtQSsi1jj6QOiIgD2M2AwX1evPsinsobJkKAIYS
         XOAmLGQmO2bcvUXe2fisJXXd700IlLZcgQdwpnF7P6eeSxxyQXp6kxr3Ow+3grUCexOw
         wLn8eVe9+feaTTibxlRkAulrliZ2PqUAog6V/ZRLu+/tCThV8UtMBgfoe+OTunZF4TbE
         YhZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sQPQXAwzozQvEvTfNo94D8pnNX14ze7bY6pXZIivc3g=;
        fh=tccar1EGGRN/e5zLIpM4jtj8d8F9lIJ8LeJDlqBdl94=;
        b=IM1KCKDJDW0l9YfbyE31zBBsayynJXbxBAg2HY5a+lNDkZ/Cyq3yCCGHZKvn9srqco
         cPp+w+rI7UZTsZBzIn4z1x6t0dhVWDP/fS/VJnG0GZF4P3U6m+Ck5sHQQcTSB6jS0UXj
         4bQ0CNFYkQoHkZbo6sK4SCT/2ugTO/Cjnv8Y6y9Szvg21uuO0LU9MZym3lWej/3uXtM9
         W20edN9PY9yEtGyx0Ok1JDcjVmkM8zM5qQIgOrQwIc+JyB9qYvlTa4hT2Uc6EfueViZy
         nNlEGbdmU9UTsQaCL+/J9nK52lM62YLfKLn93QSFKioOpOKbDajMehs8rStkbSJFrja1
         zJvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366128; x=1797970928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sQPQXAwzozQvEvTfNo94D8pnNX14ze7bY6pXZIivc3g=;
        b=OlRycz8GDGACeuMdCDFzien/uEXP6TyFgjch/RxFbvnw60rhfvOSBXn3IJHD8vop+x
         VTIz6i9ByGR/4lTJrUKO5OlzNOk+z6KuWiM/8EFPKkKtXlDA7J+ZT02XMP8ZW3yQPIwp
         B4e8OOVe9DYG+k3/5gevrUIoBVWr+ko4xa2SNyYup7qtbPlPLP+lL0nShc2CqHI0l8ij
         7ENgwwUFEwm09hBScYbZC3VLTJsENjyJEA/ER6ZfV+j6sEuGGDvxaRlNnFVlrDoZgi5Z
         LI2tQxYer7ULrVlRknmCrNEWzLxGMCJ2yvPQwojRa6XPUASMofsUK+N1ymSbZk3R7UJC
         1wHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366128; x=1797970928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQPQXAwzozQvEvTfNo94D8pnNX14ze7bY6pXZIivc3g=;
        b=uodNc6pSIOkM9qOf5YFiznDxGxWg4Rri/BtMhkAIzNsgW9+Bbhme2hVfyL/V7pTNa5
         Tcz67HvMRKvZuEeb1wG40zUylPSdkZ4b1faBHhlWsjVDINbf1s8ovDKHVQimP4KlY/YN
         ZfEsrY0MpLzyeKFlJDHitVu1nLfT33f/W7XzFu1onzB2SB9IX+ia5oTYw0zk4dbe/mPR
         ijlQUnC9TEEJJZf7NbWYog4fyfW1sez1nYjDTzPmtXHV2qKtRFh3ZlBOH169VXpefw76
         PoCFkF1mXQX9bzpYjhcNWSqPNgdybFUazvXjPngo0zxC9IKKJRLjjkTmtqQnbYt1SkTL
         VQXw==
X-Gm-Message-State: AB4q+uGre97fvnAlNSs2DUoy6QMAptHzNTGQlxmNjvIzImwe7I11FQ8H
	cXfOA2nz+C0ioiXOp7QcYO47udy4BZMjUXcvA0/pF2gUiItv0bR2O74tBUbs13u4BJySXpnOaKk
	NqN75PQ33o/S1mrO/zz9Pv3q6uReOHvIRec1S
X-Gm-Gg: AZFdTZepgetwjgoB8GCZ6cTKIcnRrf9whQFCSBEios2PQswWTTKtYbaJUTGfHcv5gip
	jVb3HQDjNR1Wn2KQKYpDpmrrsQCJof9s5CccDTqtpqQx1EIqZsl8VoRkg9dgUuW+7Btqu0Z+6ng
	nJiXyNXqlfDdGKqhLDM7N4SQt4LGMv6B2ecGYr/AKQAbZsVnP3TDFcr1UFKFrVvwIruO1lJXAHW
	XYtRTHgKi/0B8gIaSzd8NX1/+eRbaZnVZfnM667/eTiLScyG8RX55cV9vloOcVbfIPrx7wFWpx8
	UTMtHFIxgbNLJqpVGIDmZ/quRqidqBIm+X+0RSXSGG6U/QW5uzst7da9GZFeBMZ40CwKZCxZsv+
	L7+aRM+Z1uUwDYF07x3KVpuUKwWotRJVyVw7Uo2YQG/2lUDEl0fORIFk7BJzLQMcWQWRKUwHA0r
	tCNZKq38npoAT3CO7b3H1uwyqLGyoraAtICvUqsCt7W42OoGhlcfqpYN88Ty3VBq8flLMKYVT7U
	L40n9mY
X-Received: by 2002:a05:690c:a844:20b0:8b3:7621:f691 with SMTP id
 00721157ae682-8b7bb269b3dmr654407b3.58.1797366127855; Tue, 15 Dec 2026
 12:22:07 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215134108.247977-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261215134108.247977-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 15:21:57 -0500
X-Gm-Features: Aa3M54rJNKAgToeQ01FHE868P7KtFe46wLz4_86O_Muwo4t-PyHVkP2bFuEOZAk
Message-ID: <CAEjxPJ6yO65oTfT+tcwzT4zSNTc=2V-9X9DEWe0Hp5Au8tgNWg@mail.gmail.com>
Subject: Re: [PATCH] libsepol: print node addresses as text in error messages
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com, 
	Zeyang Zhuang <zyzhuang@link.cuhk.edu.hk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 8:41=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> sepol_node_key_create() stores the address and mask of a node key as raw
> 4-byte (IPv4) or 16-byte (IPv6) buffers, with no terminating NUL.  The
> error paths of sepol_node_exists(), sepol_node_query() and
> sepol_node_modify() print those buffers with "%s", so the message shows
> garbage and the formatting reads past the end of the heap buffer unless
> one of the address bytes happens to be zero.  For example, a node whose
> context names an undefined user gives:
>
>   libsepol.sepol_node_modify: could not load node !,/!, (ipv4)
>
> and AddressSanitizer reports a heap-buffer-overflow read in vfprintf().
>
> Add node_key_to_str(), which converts the key's address and mask back to
> text with inet_ntop(), and use it in the three error paths.  It cannot
> fail: an address it cannot convert is written as "<unknown>", so an
> error path never adds an error of its own.
>
> Add a test that loads a node with an undefined user into an empty policy
> and checks the message, for IPv4 and IPv6.
>
> Reported-by: Zeyang Zhuang <zyzhuang@link.cuhk.edu.hk>
> Link: https://lore.kernel.org/selinux/4C6B6272-E001-4699-A03D-012AFCB4360=
3@link.cuhk.edu.hk/
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch is merged.
