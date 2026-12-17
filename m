Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510564;
	b=uV7m+KkK4xeOczOURbuvIzRe9DIFzCo/d8tCuMMv5AZSmcjSzAl/QFk9DCHvZevm80mK
	 aRwSlSw88YrKHO+hFXJLmLQeXhcdrDrxMX2giNgVou50NjkVw60Jux4QlZOWQfXPN+oZd
	 71dQSrev3RU80hjhY/D47MzER2EcNlFJCwo4SWoV4TJSjDBKSSGo3mmz4r9QJCmDIotp/
	 ZE7pZ+5iv4AyBuBCLrMxuW3AkjzwehqGTnwKJIfVzE1IUub2k0G5GQvuJue08av+Z0dxN
	 QnWITJqC3YpRMBLobHiMkYnFMZ2FLkSk6ntuk2lU+QgKAf1zt6hAZi3b/mlK7sa79ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dJc2rNNL44hOHIKsSRpsl6G45oeAHuhKQenYHm2gXiw=;
	b=DIV1RyNSFHjCV7Na3lN/fzlnd+GspyZm0Iao/fCjSXuG03ztxfvnKVtEasyuKXmtjLzS
	 2WjdBGp1qYkTbmlVQkY5RT9lBRyRHGrpJHKfHFo2+So9ph3Jus6KlSar1fy818vF9Q0Ip
	 ofP1ybLi/rgTVsKwZDLuPkSdNCvUEsXSNj8OPedm1S3tcxtkKFn+6ddBiEVJvBk4Ql7Fv
	 hhtsRXqIQABJheiY0fX3ICBl/jQCjKmzHZ3CmcaO+iC1Lw5+9sE+WYUGpsMRi1sTf4Z4L
	 tudYfdWrxYLw61aTUzT3RROIrWfATafkgTnk+tX6fYWCuW7go1c/UzGfDRG6vf9Y/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gI2ekmwl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8DA606A323
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 12:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8DA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gI2ekmwl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4884645e9.2
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 04:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510561; x=1798115361; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dJc2rNNL44hOHIKsSRpsl6G45oeAHuhKQenYHm2gXiw=;
        b=gI2ekmwlX0lPeJxj8UlUPETM9pCD0LchO+gpSSbOr41zAD7iGj+IWd2t4mW8ezH+Yb
         RUkCu0M30lljOmwDh4oBppzM65gzo+W4BcA07A047+z3ND98W9W/uL/DYkMxXXVmK4Gb
         MdU0BjFnuaC0K0HmplFDpOM3akZrjyazEPgx6RB4JIqKDmHLI51pNZ/ls/Tf8Fe8x0td
         W+DQx/ktzOapFhxxCmNfoN04XQHTsELpV6H90ATxirsrwQbTEgeoETIyigau0bMyQ3f0
         V3NTgQ1NQIYj22hZVvxvYcDna0aFpEOzBsiZmO81H4uHOyMdJT/QpvqVTQLSTsTJ1ihA
         vkAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510561; x=1798115361;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJc2rNNL44hOHIKsSRpsl6G45oeAHuhKQenYHm2gXiw=;
        b=gb1S50lAKarm2h8atuuWLhUt1gLBraMNsjd5s/SuWz8pE/PtmB69mQv96a3bjrIY8a
         HBhSpZ2M89+q1/iGw/dSBwYTvS+BJl1gHx4Ds6sk3c+JiqqTb66V4dmarbIOLaL8lw78
         pze3P9IEvQsKVsmXBhgIuq8QlZS+Eczsab4aXPLEbyqvJuoto0iFQVbUSWAqmyofbFih
         2jmpmcoANjZo2r9QBZQRgMkO15BYN4u3G5KjdThUkZTnr0yiW5MYXlZWSgGSoLCU3SRe
         UNEON2wK0zPYIWbkKm60wmdZbv917+q/1a5RIjwp8Kp11bTkCbNC2l5hRm4eiwvXhGsI
         x0bQ==
X-Forwarded-Encrypted: i=1; AL+hErFLJIdTvdtnN5BaOMtWaJ6hcJvGAZujPQNZ2AXX2UkHdJENmoBlZ4U4C1XPO1XDgSYyK9Tsr6Gu34fwx3rZ0hbNLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGj/o4BxfbmXJ9SbVHqnLbeK+YzsyYbHIuuxmTkkFLf2ISbjwZK
	IMFN6wlRIpDcy5Fmx4O4CtMFVUJ76ZwlbiM89OkFGzLiCb0xAUDdPakzDlkfGP7EG6Q=
X-Gm-Gg: AZFdTZeQNxmGQCLB0fl+2utsmJSDB9Irvuv5vgZnap+1vtg+emrIosk8AADAQOeUEwr
	qvsTLdIFnqx9PjLWx2j85xno9Ukn+8n6K8m6Y6HqoWhMJT3wFaGCofEGtYB8dfiZpTdKmzIKDQd
	HNVmolN6rO39H6zY/zl4wc7Nhu0LVOBDby60HLO+AGNr2hbgsjDhYsX1wRE7WNifUQOqot/u910
	6WdjMEoQJxakLY7nJ5Vltm1+kjPMD9L2biVIJrr1/PX3rg0sBRZtF36C2Adv+eLFWmc3jTdKeak
	zwWtSmIZN/Rhpz52BIJJky6RCcxJvUtNJZIr9fJ32hVJrGR7OeFQTgJbN1jBqoYfKeH6bwikkJB
	YnVUFYLoHqUN9e3LSt4xaGJJ3t7W1Erw65sXqnVhOF8uMoxkaphZ5gwAKcuJ9gDhxYJI0xX1e6z
	7I+iOGh+Gxg7q90cim2xXCE0vQh5URoPtGLrdqprM5HkFPFuFarPmNlVouSjg/uQYKjEyCTOsHs
	+THjJIOmqlhx7HWzmP2NB5eqJ659C0rR3t6sej8Iwc5Cjz2/VoP/HN7cPeDTQINCvrbY99lCuKw
	nQudPqMS/vUxCGP6M/gczeyAyq0GOus9VwwNrqv6liqtnODlpIZKiIexvtENDGK2QLyN2WT3+9+
	O
X-Received: by 2002:a05:600c:3f14:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bd9e0ec4a3mr32996075e9.34.1797510561539;
        Thu, 17 Dec 2026 04:29:21 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm12629074f8f.22.2026.12.17.04.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:29:21 -0800 (PST)
Message-ID: <cbc53fd1e55ed05bcdb3f696461e7361d03ea7c4.camel@linaro.org>
Subject: Re: [PATCH 6.12.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 12:30:01 +0000
In-Reply-To: <20261208173114.589411-2-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-2-jbt24@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 01:31 +0800, Baiting Jiang wrote:
> In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update nod=
e
> parsing (allow -supply properties)") refactored s2mps11 to let the
> regulator core handle DT parsing, dropping rdata and of_regulator_match()=
.
> Because that refactoring is a large feature change unsuitable for stable
> backporting, this is a minimal stable-only fix for 6.12.y.
>=20
> In s2mps11_pmic_probe(), rdata is allocated with kcalloc() + __free(kfree=
)
> and passed to s2mps11_pmic_dt_parse() -> of_regulator_match().
> of_regulator_match() registers devm_of_regulator_put_matches(), which
> stores the raw matches pointer (rdata) without copying the array. However=
,
> __free(kfree) frees rdata as soon as s2mps11_pmic_probe() returns.
>=20
> When devres_release_all() later runs -- on probe failure or device
> unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
> array and calls of_node_put() on stale pointers, causing a slab
> use-after-free. Observed on 6.18.y (which shares the same kcalloc() +
> __free(kfree) probe implementation):
>=20
> =C2=A0 BUG: KASAN: slab-use-after-free in devm_of_regulator_put_matches+0=
x107/0x130
> =C2=A0 Read of size 8 at addr 000000006177a018 by task kworker/u4:1/16
>=20
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 devm_of_regulator_put_matches+0x107/0x130
> =C2=A0=C2=A0 devres_release_all+0x194/0x2b0
> =C2=A0=C2=A0 device_unbind_cleanup+0x1a/0x240
> =C2=A0=C2=A0 really_probe+0x4ac/0x720
>=20
> =C2=A0 Allocated by task 16:
> =C2=A0=C2=A0 __kmalloc_noprof+0x187/0x3e0
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x293/0xc20
> =C2=A0=C2=A0 platform_probe+0xaf/0x160
>=20
> =C2=A0 Freed by task 16:
> =C2=A0=C2=A0 kfree+0xe7/0x3d0
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x666/0xc20
> =C2=A0=C2=A0 platform_probe+0xaf/0x160
>=20
> This is the same lifetime bug fixed for max20086 in commit 6b0cd72757c6
> ("regulator: max20086: fix invalid memory access").
>=20
> Fix this by allocating rdata with devm_kcalloc() instead of kcalloc() +
> __free(kfree) and dropping the unused <linux/cleanup.h> include. Because
> rdata is added to devres before of_regulator_match(), LIFO teardown
> ensures devm_of_regulator_put_matches() runs before rdata is freed.
>=20
> The identical UAF was reproduced and verified fixed on 6.18.y under
> ARCH=3Dum with CONFIG_KASAN=3Dy on both probe failure and normal device
> unbind paths.
>=20
> Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regula=
tor_match of_nodes")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
