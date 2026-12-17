Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510581;
	b=X5aEATsuzYZDA8zmwmWZ1RV2SMM57eNEVFbPZt6LhQGSQiSbUHTh+4XNiPn+QpIQwK1c
	 +DhUMAQb6FE/YZfkfuPbikSbNH/LAbQ5SAf5zp2c4jYSL00vjYMH6yAD6MaDvZzPiyL9m
	 5+q3gK9zDdqr6UvBddiHJP/z93NkGiLu9cd+eXK8Li5raLKgwkXd0gocHBG9m6LG0hldO
	 dPLJTgfMgojrnWTVyIDoMNBqLXrpKXyfzAptIsucNHFh/QnbgdflP4W9RQ/68dXVEnTb5
	 V4wDyfgAOWrk2QL/kne3V9nwRv/oZdm2zr7Vxeupnb2qdDtmFds6nbwMVM2oAWZqFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=k9Hm/L9p80NLG/MlaP0YDMFtTPGPgOYXZ4p/neRCr4k=;
	b=UVB5/TAb9FS2aimeJmL8xwrhrbZrKkBNF/40dtJS+NXnSY4x8s8DJSf6Mq3l7bCvQmw8
	 818sik6Y/b43+qYXViqAkIqOK+iukM/HyhSLM18hYLQcPrUpUGkZdfS0vltHivk1seKpC
	 P9uglKrjgeeItH1YbjBNhCmU3aElTDtGSdqKMWhwUhwSnJx3bVJhDfiJxzgvfl7998O5d
	 A/6l7PmBASQ/3tBPaS6JbFX0KoEBODUOVNUosPcPt082H6JVoaHhVNUghoOyTLtMx29cE
	 eeSL2q0YCcinPXw55BK3TMJWNngk8fgX/59UjDFxQf9ETjTzKIJGiupKIs95LciIr1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AccjNVCq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05BC606A329
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 12:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AccjNVCq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so5490685e9.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 04:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510579; x=1798115379; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k9Hm/L9p80NLG/MlaP0YDMFtTPGPgOYXZ4p/neRCr4k=;
        b=AccjNVCqas9b/sOQMrDjP858ohUhVuRGjOki1P9u5xdeK7vHGUKLvgA4/Do8dW7eHv
         1NM5NR1HG4l54bAeaujWvBuVSf9twdLgS3KDLlgrstWbi+zTLqXsv41XJioVKl5qgfjn
         ha5yS8cnWQD8md6F5qWlBzgwNmL5AXuEbpb0mXzgbwrNUPlP5kUeI9f4lVW5A5qxyx+V
         ZioxDvU2X6J6PGvcT0T/EPqplqvD19KdYyIhTLrmzdnHPYShzLcNVVRR7PfFdFaW07m5
         BZ9X4V708eoXvfeB93fkd98U9hBnJFzRy7hjvgm/XDwHPrztqFY9UC8RfecoU54LFsoL
         PKWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510579; x=1798115379;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9Hm/L9p80NLG/MlaP0YDMFtTPGPgOYXZ4p/neRCr4k=;
        b=RMWUYs2lBH60tBYfNH6GkxkzPShq9BXeGIJm0ci/cP5p3OHgPNDnj2a7QsLHjtabn+
         Ezj32a4J/fWKOf6p02pRBb+2bd78hqQzRhbymVTH8hrIQkE32dNJF3eo+p2PHWCESOPN
         e5rKP99Kqg+TpddCidXqdcDPYd2lsf0ZHi4Hd0AnpAcmXDWu8CIuMJtzcv4x6JMn8Lll
         tdLFL/WAkWwyI00qY/5sPM7IG1usQjCJWkmu1F6TkNGlaLOM6U1ToT2iyLk56jqrg62Z
         B8q8uT4GL6ad+f/8Pax4l8ZNZrTzIDRpWE6xQK0Ld36Idt6F8mGmJ/Z/o5SBrxDiEGX1
         ZkyQ==
X-Forwarded-Encrypted: i=1; AL+hErHZMJoxjkRc4zmoIITsaiOetf2RQXRgs44d9Uf76gHh5sLJKH0keNJASYS4tNGmw5s5qo1T/g1A+DC4fJ5CfCQwNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGvd+fEowaOJxJkxZhrFeuaAKfV3GRtQH31UZVqCuR8wQ7BOGl
	Tm3rP4Zm8RKCXOmW7BYgGflO0mu0jyfcd8MgS/Jj+IOOXJOn7HnUnpM9fmpDuaxyc6o=
X-Gm-Gg: AZFdTZchYmoXDDBQU3IpZblakUP7CsXQG765ATPZaXAvq53tZnddusU1LPCOcfj5Nq3
	+KXILhDSa1DUghFbpCPrYQivx3F4uPn0TUnYcuM8SPy0aQvzGequZA/WzO5YaGHHuvJs54B+GUg
	V7MqUN6Ee4dnyk1X8ClkEbOKUccYmbfP7Zysp65IqZmEVt5KHiWOsWmoiv+oKv9DELhcosrmnwo
	bqvz+dHZPOsXaI8vvFbsJTMYQVRCR1Zxphj6YY1IBzaMNghA2CiJH0zYzfJHTK3CALU5nDxxJqO
	u5cBji7lxyadRMn6YFciIYVJTipj383pKSia6x4v196ZCfUi+mSV45Dv/A5+RMubDe5NJ6STHh0
	vzSbE7lW17chdpnqUV9Q0h+MX7kNZ0z42zpmHhXEeeiLRB4u0lWCeU0nTf/V6EvkMamIQs0aAJA
	U9VW1Dd8sLt/1ekduzKpBHooYJq+LyyDCypkDKftywUAqeIW5huEMHSv745la8UOMXgvqmgcTgN
	mO0LkKnJvuYxswQMLkdBSWipQEFp7MWhnQ8VQigEYqYSfPtaMUsGcS93cVvf4rGR1rIvVU3fC9/
	aAPk5+QOwP30glZ2EGu8U56R5L/8MDIYZdoCDNsSpPjmNZ5RxG6FrRQ=
X-Received: by 2002:a05:600c:a46:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bd9e0ad8bbmr31743725e9.5.1797510579230;
        Thu, 17 Dec 2026 04:29:39 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14984089f8f.44.2026.12.17.04.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:29:38 -0800 (PST)
Message-ID: <161b7318d08d9100da8499f5909d22cd59805b22.camel@linaro.org>
Subject: Re: [PATCH 6.6.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 12:30:18 +0000
In-Reply-To: <20261208173114.589411-3-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-3-jbt24@mails.tsinghua.edu.cn>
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
> backporting, this is a minimal stable-only fix for 6.6.y.
>=20
> In s2mps11_pmic_probe(), rdata is allocated with kcalloc(), passed to
> s2mps11_pmic_dt_parse() -> of_regulator_match(), and unconditionally free=
d
> via kfree(rdata) before returning. However, of_regulator_match() register=
s
> devm_of_regulator_put_matches(), which stores the raw matches pointer
> (rdata) without copying the array.
>=20
> When devres_release_all() later runs -- on probe failure or device
> unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
> array and calls of_node_put() on stale pointers, causing a slab
> use-after-free:
>=20
> =C2=A0 BUG: KASAN: slab-use-after-free in devm_of_regulator_put_matches+0=
x67/0xa0
> =C2=A0 Read of size 8 at addr 000000008cd60018 by task kworker/u2:0/7
>=20
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 devm_of_regulator_put_matches+0x67/0xa0
> =C2=A0=C2=A0 devres_release_all+0x132/0x1b0
> =C2=A0=C2=A0 device_unbind_cleanup+0x31/0xf0
> =C2=A0=C2=A0 really_probe+0x318/0x3a0
>=20
> =C2=A0 Allocated by task 7:
> =C2=A0=C2=A0 __kmalloc+0x6f/0xa0
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x218/0x630
> =C2=A0=C2=A0 platform_probe+0x7b/0xe0
>=20
> =C2=A0 Freed by task 7:
> =C2=A0=C2=A0 kfree+0x6b/0x90
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x507/0x630
> =C2=A0=C2=A0 platform_probe+0x7b/0xe0
>=20
> This is the same lifetime bug fixed for max20086 in commit 6b0cd72757c6
> ("regulator: max20086: fix invalid memory access").
>=20
> Fix this by allocating rdata with devm_kcalloc() and dropping the explici=
t
> kfree(rdata) exit path. Because rdata is added to devres before
> of_regulator_match(), LIFO teardown ensures devm_of_regulator_put_matches=
()
> runs before rdata is freed.
>=20
> Reproduced and verified on 6.6.y under ARCH=3Dum with CONFIG_KASAN=3Dy on
> both probe failure and normal device unbind paths.
>=20
> Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regula=
tor_match of_nodes")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
