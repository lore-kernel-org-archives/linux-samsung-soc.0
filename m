Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364769;
	b=ymbGVg98FxgBYK7sTkWZWDfu1VYUA8QAvO2LAL39ELIf3eCsmEZvesj/QNIiHmtAYbhb
	 up3cAlvrbCgcrALXgS7VYemZ7KwGXGHQgoMLWZ/wYA+t1LlWdHkN1k4K6eQDLe58Ua06A
	 q6bS3UuFuIRnyPblHvh0Io+hvC3lDyc6teYj9kmHxg1Ju1FuAWGMDtDiOB9kfYoiHkYMY
	 ti1VwaqySycq4KXJppSVH7GowjVk3R2fRcgV1IFekCvg4aQv3lJyfRrS84b9OaoCI2mYZ
	 TKJ9ZZDpda+RfNsx77Cqvlw1qhCLV/cF+kuBIcBOf1lcK8HEKKRnd0y4WTCt1LMgk0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
	b=rNnPdkd15JOAvpc+0TmK952ZhdLCUtF+7gyMeWbDmXKwBl86gXinPQvrpuyy4jB+upt8
	 MBLmEluf/3LqkvY61uqcTwUzChWfX8L3BKVB4fYTwczQVP8z8gKltplHaZPIiGUVVAQn8
	 WLsW8ZNP/reXDf0zKT49vBg+g+HihFqVZjsxKMqv+wdPhGwKOaO+Ul+mXF+bha0YR4CV3
	 FVt5ZM2KdQcbw6zhFTmhzj+Zd40iUrGauRp7LwIwAhqpx6WyBaUmZLZgkik2tNPYZrmff
	 wTVHqyICH8xV5fVWaZHTUQVdDAMavM2akJGS5mihNwNHmglEBwX9DBw5BH+vkVxbHbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64954606A323
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64954606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so36838775e9.3
        for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 01:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364767; x=1798969567; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=U5L2W3wdH78Z/d27vyOkDZD+1PYl6BhNJgYj315baLRPMZkAsOfXBcVXJiMZB3CQfl
         gRaxxfWPNzh8Q+Dx7A5g6yK9c8hup4n/yoG3nAE745oYtlGR03mYiv6gYBUwn/2gcFoM
         Xbnwa2+6G6mFkTH2Q+Iz2hzmym04AE7zsKsJkknWG+hcU6Yqyy26CZYGsLDTMmYoR4RN
         nOBicJnyDTGodykSIcetpgo+xOMjCFM38ZLkUgDXbIBN67he8G+VfSOsXVpkhH3L5fmp
         9KWnggbigxHSb56ASs1QqBD8U9AWututTyajcwkTAgrsKpLwRaNWHd1S4NyUCQY5FBlY
         A9PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364767; x=1798969567;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=c1CSg+h9mEZqkwPMrfWuaH+dcbLuWB4z6vdhJB7+C3N/fw+zHxoDbeZfQfYSXPju+l
         YfowD7+PURL94JwC6N+hTcyViOUYNZ0bmbhJ9tJc4L5w/DZkDzywH1waRnfIB5asebBR
         el0hMHmlaSr7a8jv+N9dk5rWRF1GpaftF+QoSDOrsCTCiGylVJ9o5wbnnS9GZqpI+iuV
         xOiW79vfDzRLaDuJWfqdHsIkQU7RsbDjg6b9DAMAbOepJnBvQ7ViKBm6HAomkIi23xFj
         DwB47ib+kzUGC0HtDAqNmiG7MVR3TF1Ngmf5ihRRKIzWGPEKvqXTMLVepI/rILa3g5HB
         ejTA==
X-Forwarded-Encrypted: i=1; AL+hErHRUkJq4wVZX7QLLpDDhjCC15zsnvPio9utoOX7l9Z00LLdLU0mJM+ywl/WJpvoqzYifA8rvO2Pc3xGJ+lfdgT/Iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0+3ZuWxnUvhtlY5LZZg49IDsC4U6ev/J0YafXaVT1LRD/qJr9
	bHiXeACXaNjwjyMYanS0yHrZ0jVK0QoM3c9iUpp0WVKEcZV1VbnBvMiFLlgMaq9oBaw=
X-Gm-Gg: AZFdTZepNagPTJHvUltPVQ44J4QtOvX6kxwqVSxR9hBodPZfZmKtsGttgMn7yF21TvS
	ImcAqnxqIR/QJvtVJkIb82hdCB1UDhJVkci0bv1qzSn96QtPG96dmhX5bhTis1FVSRITcOiT1Jw
	ICxsN4cEBpHWtr3RDdGsyezt+ze70OwTB0l2yCCPEc3qFroGYyl4iK5niBl94zccztTnQ4bgqAn
	/Adxx3vtUegA96RA06neWCsY/gvRsas/JKPomNpR5i2DBurm90zgI5djt4hDXkFGZpSGv2S85Ef
	FuSvB3Kk2Hnnz+wMDUocmfHpTkCdiFDo2PeTp/ORdhTA/Y0SKbfmQT0wknVWa1DHWxC7rm2sFkT
	7GCl5fb+9GTqwDitWQwIrrTAqb0B6cUoZfTqGwU22q3ge6jJrObDoOGMy7Z4absUaWGJHlNlU1V
	3kIfRWl3obzSWWuKpDfUsbbnTrpmKKM6X/6iGcGa7FCIN+WfJfGSn6MONhUW8LOCXJHMjRHRczQ
	78pNgogFmwSle4QZSnBRGK6W1nOqGhkKMorn5ouZ6XDW5q9X8Mfft9fkyT+7inRlLFnw2mwMz3U
	VA2u5RR2q4ASp5Fsctt3vpNAuMmhUqaBUun95YuRx76eTwcwNJlV0pI=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr273173135e9.21.1798364767630;
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm704189235e9.3.2026.12.27.01.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Message-ID: <a87ffbd9e82d98dccd24bf26961645829ec15846.camel@linaro.org>
Subject: Re: [PATCH v5 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:46:56 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> The S2MPB02 companion PMIC shares its I2C address between the
> regulators and a flash controller. Match it in the Samsung I2C
> transport and limit accesses to the common register range through
> LDO_DSCH3. As on S2MPS11 the revision register is at offset zero.
>=20
> Add a regmap_irq_chip for S2MPB02 in sec-irq.c so that, when
> interrupts is present in DT, all eight bits of INT1M (0x02) are
> masked at probe while future child drivers can consume the domain.
> Cover the documented IRLED_END source (bit 5) and group the seven
> undocumented bits under an explicit 8-bit _UNUSED mask matching the
> S2MPG10/S2MPG11 convention. INT1 (0x01) is clear-on-read in
> Samsung's vendor driver, so omit ack_base, set .init_ack_masked =3D true
> to perform an initial status read during probe, mark INT1 precious,
> and keep INT1M non-volatile under REGCACHE_FLAT_S so incidental reads
> do not clear pending status or trigger zero-initialized cache warnings.
> When interrupts is absent in DT, sec_irq_init() still returns NULL.
>=20
> Define the register offsets, regulator bitfield masks and regulator
> IDs shared with the regulator driver in
> include/linux/mfd/samsung/s2mpb02.h.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/mfd/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0drivers/mfd/sec-common.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 8 +++++
> =C2=A0drivers/mfd/sec-i2c.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 32 ++++++++++++++++++
> =C2=A0drivers/mfd/sec-irq.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 20 ++++++++++++
> =C2=A0include/linux/mfd/samsung/core.h=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0include/linux/mfd/samsung/irq.h=C2=A0=C2=A0=C2=A0=C2=A0 | 12 ++++++=
+
> =C2=A0include/linux/mfd/samsung/s2mpb02.h | 65 ++++++++++++++++++++++++++=
+++++++++++
> =C2=A07 files changed, 139 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
