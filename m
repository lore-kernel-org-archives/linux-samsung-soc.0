Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510337;
	b=NH7HYM9VJ149N21H68eGhBMvlm47zQWTB2NIFjSDyuWN1MDCUljW+vMpx6O0F5mT2FuK
	 lQBg5J3G3q6I9ZIAErSI1RYgx8o2aLhHCTiL3hsPXsQBVQ7T8/31zPgFkKrEVZDmddXSV
	 r0bqBdp0NX8gG4WSBBr2Tk2tH6xncHW/D0N+djgOFKg/0Guu12u6eWk3uHRsKFV5reo+t
	 kT1waSZaOC/JPT2C/eLmTpQxlKfTGkqd36afk9+9An9oR3R71ZRwdwtdmlqH/svA/J4Au
	 9OJRvgm2cg3y/5UTYaVH7fPQZsvyDmsIX+D23fzXTbmAzHORUNKcX+1tXZX7RFRVKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=BzIUV7e/HKw469jcJbKLzOpiQrbNWsdAZ6uJGvf/10g=;
	b=QTe+sQTagxBQ4FpA8tHD6o8vmP5wlfz+Ak4VwjhBWtIbOlUZATgoJi1AFF+v8GBcmFgd
	 rEdb+Quq9r5hHdAQ4u7W7V+zfZY5crVSxiBDjBpHFKPiPWs2jHAL4Bd64EIvvUcrWOLpJ
	 jlaf2CtvHgaha0rl2ZGESH8A1zy8xQFA3V3KhsRp2QTOLyT5toX4V5KuNe6zzyXk2/Cs8
	 Rqhfc7IkZFbzgkrQFXT6Ep8qkDezIWm0Ffe8AYOt2JZhc2wxrlkbEglleDI6/z116I0PN
	 AeSG0Pa2W0SuWCDIeSb2h2MKSee9rgyrIR/oO4JkSYmig2kQp+vcSdGuKU4mr8hc1DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FhGSxDk0;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F7A606A31D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 12:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FhGSxDk0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so545516f8f.2
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510335; x=1798115135; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BzIUV7e/HKw469jcJbKLzOpiQrbNWsdAZ6uJGvf/10g=;
        b=FhGSxDk0SnUsHDToXZHLmWSe0u69/qmCX04mpC1PA6PAHV2CbDWeZc/PdkqE56vL7M
         Q/0XYF6eVxgZTzDI6eggPlRvs4Z6Y6q/qWvGBaHILz3FWengsgRN6cYaEvtrMvhauww2
         nikS8INf/I96cBQ4jAkixKb1t5vPJNraC4p0hUdFzfW3+29stYxMnzwv7qBSzA3EfCWR
         heEyQSJ+Tw194wkvC/c4bR5HQ8vA0Y4WpjSmayuHn0mczIVEHPbsACmC0PKnLE9JOHcJ
         /kdR+6DQA7nKuIsOD7fBab3nQpmlrLNT7tuWnMJuYB6Gp4Nx+CCDsQwc9mio21bCyffT
         bEtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510335; x=1798115135;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BzIUV7e/HKw469jcJbKLzOpiQrbNWsdAZ6uJGvf/10g=;
        b=Tmd/mLqzIp0v0KGKgKk6/LykXLG0tmLwEk6VZ56bgX0JR6/0fnc45tRUwxTAkJEFE5
         PIfBM5XSFs5iohUK7wf/eMmznfukQKEIFfiHi7eE2J6EVLoUxeuegoiCj3TfTYcmLH38
         p83i7Vva9WlsRR1Iblu6J75q9yyzCyc8Qbq/adrEQoVppUsUw2o4w7PWKlL6kzhwau+r
         RvfcGE6UHiN4hHWw1D0ORiZqsJzR7QiiyN62LBHfcAgDvADdm3D4sJOoMO+LWrANTlI5
         Uzl7s8Jcn4Wk/kpnf0SkLGnXRXGuJ3X3o4N8URdPgaKuyMrRMtR+HO8I/DNBqjiyI0PE
         cogQ==
X-Forwarded-Encrypted: i=1; AL+hErGUAgeApffesgU36CrrAShmEVaenG18rge4528OHihF7FSThlPmovygQj/Zf4bouVexXpmqwDtpN35gPKO0RfwdVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNrpvXO5vsW7/EP9Lf2UkGV0jAbKCryvmp7TavVyieZVCEFzLc
	Tovtn1j1J+YQGe9iiasGEFZaXGaqCtAzdUdH6BK3XMt/RDMw6iX1I4XeqbSvuI7ra0duPLbiYb0
	kfDiuJYBnHw==
X-Gm-Gg: AZFdTZe++UwMukRMMsqC3RaFX4mb5ACmvrq3KDZWUfN0OKpMJdUsQ3GQtpbQUE7Ml1w
	qchrkyycto6WK0ZrZJTyP137jBY8ahjyazj2o6bjzIOhOW122zr7Pj1/S5J4iFjNCgSoaB1ilx5
	uYYmX+X73AEtFNO6nbEYtJxYb/fuPYRwfn1rWB4Xaje5pHLIjY439jcj3LZspa93JpVlccoH08Y
	VLfsx/R8vpoTVOWwcDe5H8Wklz7CCcngn9WJvtk8Rn9tbaS0KuxfJGoGk4kd7gI8rf3pQx9aZ3I
	LPYFgIYzWvJyrFBbjv3GfPQrJiJFZ9p2bt2IIL+HSeM2cwyYfvfrSZaCqR0QA0gZOjGnUc08GtI
	GBOjuXOv3fdmGLAzEmdSHKGXbCBGTsJ17F7PU147Lsl8hbGfgbK5ftOc0JcI9qtiVfgdwDHyJyR
	RuPUh838hb0scOAtAHmvgxqYdY3+qxRP2EgYV91GoK6WgX+IIzecZ8lAvX6MDeGzCBD6xhI4YGc
	8Rn2QF+URd52NIiveoCD09taXr5XlWKnCDnRoqt8JFDYRHgjAGN/+Pe/kgbfVHzkjrM4I1i+Exg
	LixMRiAomeLxXmW1WIXl1eY88NRApC6z3mFgv2m4aw9Rnd+lqsHM7pMlYCxPK17hX7x3b3l79Ru
	+
X-Received: by 2002:a05:6000:2282:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4ec1d79c50dmr2507563f8f.20.1797510322234;
        Thu, 17 Dec 2026 04:25:22 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm1273402f8f.12.2026.12.17.04.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:25:21 -0800 (PST)
Message-ID: <e567c00a3821f864ad13b3c59bba4fa7c8d84d82.camel@linaro.org>
Subject: Re: [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 12:26:01 +0000
In-Reply-To: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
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
> backporting, this is a minimal stable-only fix for 6.18.y.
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
> use-after-free:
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
> Reproduced and verified on 6.18.y under ARCH=3Dum with CONFIG_KASAN=3Dy o=
n
> both probe failure and normal device unbind paths.
>=20
> Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regula=
tor_match of_nodes")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
