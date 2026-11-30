Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796003145;
	b=JSoWP8+wQ7AsBijZ/X1f+3M9Ix31ju63aHyd8RI9KCCN470EQeVTYZ6vDkIzjNzzFx08
	 oMCucTlwcc4XJgGul7/jrjNkRpybUWL2HLRy+IcdMgLdS77/q8GM3a9OQjcIUox9higkF
	 EUoZxrJg3LtnW8ftCz62EUajL9csNV0KtV9DAmFMqGeQmsK9rfJfKJTHyHhvbvFD8j+LK
	 BIZ/Mkh2oCm5tZlyGSkoY6c3m7MUkBQxvXKMSDuh0+9M9VT+WsIy4h/1DkLrZdGkwQ964
	 bV4bW/8cmLLIXYbaUkvtgLW4z0O8FcXFJTX+mqA4SwUy9J+hBcVY3ZhbhHimu0+MBIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=sZED5lBZzciwQV/Y6L6XLQHJF31ZnXibts9ETmHyzaw=;
	b=C4VxIUor6ZnPgXtMDa67QqyFIj9IVsfIhnMhO8mj87FQ8TwqEYLSsOljRgoVF0o/cEnh
	 ei35c50VbqRxoAPef6ZwbJ8uhS48/F5zOuYI1lbLuWsDl7AW3700N15KmOdaol3cnFuBH
	 mr8eMyNMPDUgy9nWUx4DsWEhWEVXzN6qFDHJKO9VZxyi2gPbpYRRgRp0Ly1a5VsIyR7D3
	 mab0nRnpTVMKPUrBJRDHLSVi6vQGhlS6bwj+ana/w5tU7UOT6ogcbANBHYdJlG3NGUvk6
	 THyclqMdZ7G9bHDIYiV0qbys5ZXqo4NWmvcCYS0XPXc3ke0h+Q+6/tJN4rjskxr+gsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b="J6EnxA/j";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6E4606A31C
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 01:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6E4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=J6EnxA/j
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-53ec92375d2so6118652b6e.1
        for <selinux@vger.kernel.org>; Sun, 29 Nov 2026 17:45:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796003143; cv=none;
        d=google.com; s=arc-20260327;
        b=esKM1p0vfdmRc8ZF3Q1EUmazh+3PcllBs4nzrUMKy8akYAqwM4eZYlODgC6CcLFVvq
         pKGr07Caevj4kPZvmzVgQfIx4Rd0yp4+ASkbhb+GyaOOF5My/fNZat/2qdcFkiaxab5v
         DhnCJehmto3/lYWOBHX8cOMud0oEjArP/LFAlAP5PEpGVYpc+l95vYYGEi1RaClEMGVP
         p+faGERqfHuMFTMGwbYOUKz80WF/iAWyGDGmFMSkzL0R+J/4WDOZidFec2aBF7F/XJ0n
         TNuVVG4oU2HnaNouXwpKzT3X/mGi20ub8MxjI8DIC2MRFCnMYNZ7Ljif+o1cYGMbDvLn
         WNTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=sZED5lBZzciwQV/Y6L6XLQHJF31ZnXibts9ETmHyzaw=;
        fh=l2l+BKIhep14i9a5yxIzwDvgNRHYkyJlbYDDp8LiW6o=;
        b=bInJo3+83DNGFjWSfCEyACsDDNU6ZvlX6e3iMsVMUbsKluNrPE6tCyCSje+AWAI69Q
         AXBNTURfsiB2F8vehWRC1+5/Zr7PXGk2s2iFNFE1uUyJxSnd6w2uMg+45eI+LmeU9/sa
         uZXecylNWtWL00gNcRGpSBWEvzHsN6gKpDZR8f7guVapvlKEMP8I/meX2uczL2kqtafO
         caOmq+qtPCpInPpms6ji79BuGMZLO5xr1huATIyZYd4URvQAqcwksEZK3LiaOBSKKFRN
         qB5MQ4Bg5OqBXBDOuLGvVfo7jaMlJZCIsIcthrjuh5/oRjGA3/BlwgUXqD223Hq6/C9d
         6nFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796003143; x=1796607943; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sZED5lBZzciwQV/Y6L6XLQHJF31ZnXibts9ETmHyzaw=;
        b=J6EnxA/jyqSYfEMMaxo07KHySzJyQo/PklWt34NkSISQRrICltSuxeIJly8SuQKKcs
         lJwWzuFJkKWqNKnzBr7BZne600O+2sDJjnbV+TJTUCCwAcSH8uPWynH1F4xv6nzIlkdX
         0bGOy+GDXyMY6itCURYCnZsfKxgglEv5Phl2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003143; x=1796607943;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZED5lBZzciwQV/Y6L6XLQHJF31ZnXibts9ETmHyzaw=;
        b=gKSYUl753PLUFoM34tkMy2FJlME+D9vemIl4ZWeVewlzw72KE/h3djfT6fXXDJZfe2
         /WVwOE0GRJVlPRvpJVLf9hohYsQUNCothsjRm9NPT0d9q34a9de7D5PGkNg9ydw09WbR
         3H59v0Eh+XfNrf0E9BLWFKhzgcL/HzRUlbD9Ci/iiZ9OswPC48HgZlXXoSHabhh0d03s
         7JYsAia4IjRLEej7X/wuewo5knKBfbC+ggt18TpfbVxUjcgXW3p6kk7QM1c21L/dVPZQ
         J1dRW6H35gtyXNdQ4BXf+X5ShUsllNRwehCndSpzM8plvJ8JnH9GeUFbS6CYel1flzGi
         yxoQ==
X-Gm-Message-State: APuU4Z9ORXDuI0iqTRXa5L+wFgt+nmukfW2mL2qp/iS/zLNAWAxjP2Gh
	kw/smtzVkXUMoE1r6+x0ohL2CrZOHSTQo1PUZ3TKUIR0+uTFh8Q3uzZM3cRWoJmOKSr2LWNArXo
	eQJhib7AQoL2HHV6YX+ht8WU8gUdf0j7VP/OK8U0cTe3N7xKcpDo3K7Oq+I8=
X-Gm-Gg: AZFdTZc8u5d54MSOmDu4/oOvEQUKLCu/t5eyVU/R7fj6ogQXNm7FqwjUuQXhQ4JZQlP
	RmuVcS0hWAn4+C06Rx6yDKMr0tr9WGZpyXC75V4csviOY5UFJhqtbGgDIuTbcdEPqcuVQVhHvEJ
	S7ro6W+v3lhyPEzfTlBi1eaWvFRFOgEM5p/E/JU84bix6PB3/ne8MgCApPRJq8M9khg2cx2vLeS
	q3zAx5SeXAdYMtNjsOymJHUIHbG568YKwG2nQ6tA1JjtjKHce5nmgOk9Trf2gUN+6Mqy0zJXlfN
	cfetFBbMM47+06ecFgt42litNxKun7aO5SpiGjDxmEKm830Ek2qePdZ6/qwq1qO/0Vv560HAT9M
	0oa2Gp+1Jt/kybEsKMt67K6y1szEhNnocdmwxggieqXdrBnvilBcme+cE7yDCmqH440aC+Q==
X-Received: by 2002:a05:6808:138a:b0:4dd:18c7:5448 with SMTP id
 5614622812f47-57a0cfdf3bemr39081073b6e.56.1796003143556; Sun, 29 Nov 2026
 17:45:43 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Daniel Tesfaye <dl@ieee.org>
Date: Mon, 30 Nov 2026 09:45:33 +0800
X-Gm-Features: Aa3M54rVS1vdopWjoukUnTdQanSGVbNNMIjFBY7rkXqUDdIFficvHrqlKOqJKVs
Message-ID: <CABqaJzoaJMVNNg+BdKrg0O8NUDsRy2R=YGotTG6c1zHO4ySMNA@mail.gmail.com>
Subject: libsepol: sepol_node_set_con() crashes on an unset context
To: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,
We're reporting a bug we've found.

sepol_node_set_con() crashes when the context attached to a freshly
created node record still has unset user, role, and type fields. The
sequence is public API. The process dies in sepol_context_clone().

Reproduction:

    sepol_handle_t *h = sepol_handle_create();
    sepol_node_t *n; sepol_context_t *c;
    sepol_node_create(h, &n);
    sepol_context_create(h, &c);
    sepol_node_set_con(h, n, c);    /* dies here */

    ASan:
    SEGV, READ at 0x0
    #1 strdup (interceptor)
    #2 sepol_context_clone  (libsepol)
    #3 sepol_node_set_con   (libsepol)

Root cause

sepol_context_create() leaves user, role, and type NULL.
sepol_context_clone(), returns early only when the context pointer
itself is NULL, then calls strdup() on those three fields with no
check. mls is the field that is checked. sepol_node_set_con() clones
the context it is given, so the call above reaches strdup(NULL).

sepol_context_clone() already returns when the context pointer is
null. This context is non-null. Its user, role, and type strings are
null.

Observed with

An ASan build of libsepol. The same three strdup() calls are in
current context_record.c on main.

Expected

sepol_context_clone(), or sepol_node_set_con(), should return an error
for a context whose user, role, or type is unset. The headers do not
say the caller must populate those fields first.

Thanks,
Best,
Daniel

--
Best regards,
Daniel Tesfaye
