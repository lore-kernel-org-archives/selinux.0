Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274086;
	b=IrgLGNaxhGxWwYrIkSUntlHbkvd862vRSnfXBn54UoLzGwacxClABaRG37MdBO5v5y+B
	 nYwxIvjg5pndWQlfqLgy450QXB2l6ef6FcE/IyAzgj/wmyF1umO1YuCs73YiyAOJVak+c
	 pHevfKzvC+rpBEzPdEp9twep57dWL7PCvtfBkCnnWkVobFVlUNntnIdOV6l71olMA75vJ
	 Eo+qSR1ZRRLkhebGsY0CZPrQqPrLWC/sV8le+l7GTpDtqVgJBZLUedb21yiy16igmtskY
	 vDgClurF3xJvBLJTVqR43XE8L20d7/ExwThgVh5l6+1ZuAor1PmQ7kuCjhec/+KrfXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xz/xyaDqOrTSso/hfiKnflhAVo//Li46TxuDilvpus8=;
	b=XZZNxvlza96WUBGz7DEIGgWXnG9tkgEYtZKmSgdYh5BOBCZuNyVazD59jtFpIQdl7MoX
	 5JYUiNcNwNwtIfLd4ByDuifjO25LnYwxVK2xzFk/JcpHi0dtpadtCTYCm/etUeALYKH/+
	 l/MUaKg0LkU31L6Dc3LVUs1iGyIpzLAk/wvf/JM46HogfkY3sy3EZJ6BoEthlVTQprXD8
	 3Hx9G4tQP8+iqu8BhYUK4gAzwKsV/wt3+fjxXmLkVg+BO5t66iRD1aZMi3ZbxZlpfp3ch
	 icrBInNiq2OMFTDrNCwtwkVfGDxcpSpFk/iE64gHesEma6IO8oDeOiPRBcpPo6EcT3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O27pofbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4B0606A327
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O27pofbL
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b0d126f631so33236957b3.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:48:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274085; cv=none;
        d=google.com; s=arc-20260327;
        b=o6Vm+uusN0LnLepNRqEsAuprAJirde4AJCGO7cj2LDj8+ufZNS6gqw19y0CbnbR5V3
         Roe8YFYgUxcGEACpq7o1lJCV3fwPqdefZVLee0RM5jJpa2Fa9eYscbBmxwKl2sU6fxw7
         aG5ldF1MzWHQLjr7BrPVCbZqwHZAVk8IhGMxOLqKQLa1ZfV50SzcNZBuFHTus5pg0kOf
         qheGX1z3byh89EubXulogaAixqSzhA47hNdAjb/18TXhYlCNg6rwi7y5YEZY0VglF+O4
         3GvP95XxleCGbKINNJuaRyRAZ4apmpPSWmuwye+12UunSJ3x1ACMt++Msqv25FWQ41BW
         h2Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xz/xyaDqOrTSso/hfiKnflhAVo//Li46TxuDilvpus8=;
        fh=ZqF7f5xDKJfaHDFZ4WpQzSZnxqLTmCxNsDq7Iy2TC/A=;
        b=qgm/I5/Utyq+cZF91TEOD0w1cToByTnWmsXgNQ1G7l3L5+9CWoHUQOoTUnIcU/d6st
         F391zuD08Z2QbmJrdcvLE16umF8rdRV56hkYpSSndq3IQC+RPJw0e4XTAUm0fpm5JyX/
         pRGbo8sYW3l46A7/MoL3D0qjuZSWD/Rq//fW+3MC8dvO4p2MWi4bjOJyiFJjOM3VhN4E
         fFCk6bIgmybouFKmH1OoMtGBNpa6TDGSV+JpAFpSWtK4kx3bw4eSs+FtN4BmiBnePzDf
         IUfKabAxLnLyCaTKVJMElP/L3u5NuhBs130IIiGJSeCVFbmNEsM/ddSvHO0O8kJwLzEL
         0EZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274085; x=1797878885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xz/xyaDqOrTSso/hfiKnflhAVo//Li46TxuDilvpus8=;
        b=O27pofbLRq5/2EHe8JdvdTiiGNF4sh5h92hJoM0W96l+8KOJJEpScoshZCcpDDjxiL
         3q4N2L6Uee7uLrVfIRMU244Zgt9bxhy8QpgJ0FA9RyrVvXp0cM1L9LaaAGFTY+qZkwbN
         zSzTN/a4rBL0n+T1WPmqldjFweWJyNlW5RSZr5k6b6dgbQGyFTeARt19dG1Iliy67ifR
         1kVHbxgrbRtDzKI3OVX4GTlDgvqMTFGpOzlIaWWa3PzzIhet6C6MnSCp+Y0JIFZ5p00g
         Qkpy+1NKIPvIxTQhSGKQvK/s/D/g3blNPyKRfqcVqnjk9OWqR/mN5LUxaNP490jxd3k7
         86Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274085; x=1797878885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xz/xyaDqOrTSso/hfiKnflhAVo//Li46TxuDilvpus8=;
        b=TfQ6WZl/rFWsJbBmYa9fN0m3H0vynneZZXN4gx2MPXlJdJ+sZ5S/jUoomwDw2poLkR
         DUuoftp97XHbMOJXbU67QmSoLYEhyCGxox8YVEoUckMeunMlcPIB3z0OD7dcE66geDpN
         lGrlt5+ZmdUngOrxlE5N7ULJhhdXgX5VRxgVm6fJ94SQbiRwOwcg+ovV8ULgddt2JVfF
         xlLg7D4bxAxGZ5P0K/5/g8gyG900ph1fa6daSV9zyiZ1uaIkQsGzAzYAnn3ciBO4Mnuw
         U3ETpnhjdXjSuYZvshNWR1UrHHIig09Jlyqbvzb2ab+nQe0F15+yU11FtIH6lXuobpDi
         4Dlg==
X-Gm-Message-State: AB4q+uGMnqJsTJbGkPqkpwgHv5BBt+lsu72v9HCnEE2YFoibmdQ+x4MC
	UjyhOnh9rgaf4C6AOa5q6CUe1k3jCTVqKqj+YW5XrWZKLv8n/ZLbxhkP+S8AsywtnXRqmWN+sU2
	xCarup4gw3VBz4xhl+OI5p9JGKJbjsw3m+tVk
X-Gm-Gg: AZFdTZeaCrKowKd7mwzR9r7oCnQ2EDg1ldqTqSdygXktC2XuVaObyxz2SMAZ5VpxPCn
	5L6hry0lB32+slQP/ekmOMKzrdy4zJ4vQi/E05p5oESo0pwsApPKYbbyZZQXKj3tcfr4HhGSdwc
	YT+6JRPU7OqNXENIS4onrBuh75mu+BjHFYOeVWAUmTAvt/EOaSL0JL4JDxW/YeS+bst+4UutP28
	S0lY8uYloFaZq5i/hI/RtWtmQn4EmqkkrKow0ComGFmdhg6/Q3aQigDuNbUS8AMLw1poL3dcqQ8
	5yLk1HbywAeyFt5SwyWKOs7t0yIb8tsfemMTkT1Nh+ZnCH8h+nGzLNhBkbkj/VDxNcrEqIK14PO
	bXTmviuHh0cGX6gRRag6facshFeVz3deYjtFvY3QUzxhsU+o+epI2MW1r1W/NaenA/IW4snE2jr
	VpyHpfSUHZzTfZRkWaAnmCki19fIP/ftlrxnAqTWneuEvj89FCUS3KIghQ2elsJenOSFt+w9nCB
	tAhxfdl
X-Received: by 2002:a05:690c:6:b0:8b4:a76a:f628 with SMTP id
 00721157ae682-8b77779bcf6mr27989457b3.20.1797274085490; Mon, 14 Dec 2026
 10:48:05 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214171347.186076-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261214171347.186076-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:47:54 -0500
X-Gm-Features: Aa3M54rxgqyLQgy4v4ecVRoYn4P7uLidVt7vkMVqqAKJpzJ2DiQrRAMyoumxe78
Message-ID: <CAEjxPJ6=dLiCy8MyaSV0JGMc_bFjVWLF_CJvcA1-2J6WR1Y-dA@mail.gmail.com>
Subject: Re: [PATCH] policycoreutils: fixfiles: tidy up the -N/-B exclude handling
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com, abjoshi@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:14=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Follow-up to "policycoreutils: honor fixfiles_exclude_dirs for fixfiles
> -N and -B":
>
> - Drop the EXCLUDEDIRS assignments in exclude_dirs_from_relabelling().
>   Nothing on the -N/-B path reads EXCLUDEDIRS, and every other caller
>   sets it from the function's output.
> - Fix the comment on the pipeline status in newer(). Without pipefail
>   the status of the pipeline is restorecon's, not find's, so use $?.
> - Restore the original indentation of newer() to keep the diff small.
>
> No change in behaviour. Note that restorecon -e alone already keeps the
> excluded directories from being relabeled; the find -prune, and so the
> escaping in escape_find_path(), only avoids walking those trees.
>
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch is merged.
