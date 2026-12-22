Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959536;
	b=yX9sVGomw4myR+VOOgYdBb4VFWW0wB1uKxxciOjSKf5q+4cl1hqxQsfUm3Vm/IgDdiWK
	 wPYEmoubiNhIbqSCTDlCT1mxgpYoiMNzwMBneUwm0mP/BN6uy9LLd81iKOD7AJ0IyH+xS
	 M0+Fs19BV8riR/YiPM8vh0QEmQqoY7yPsTFLo4ei4bJGssMKJQGgkMb41F03GFQVPgBIl
	 adexRU8sp2MB4oxXURHkQUnE7r16wnuuGc3gUMsTpWRa2GJmYoijz25GzI59uRWZ0GFm2
	 8c83brjrjphcO68SvW1cfJ7gNa1flzgDveCVxWFZELKxE19lwH6apa3wFtDrANcCqXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
	b=SLBmShMx0MLGLwqLAD8yjk79+WfZT/mRrJsUQYHaxea3CCecf7o+Nn+B6RRS8PXRm+YT
	 rVINaJVHXZ6qM/MEwu0kxIqkR1fWbHN7VGk5NjvzYbgiBTwPS6oXqraqvInB8aheUT+eB
	 zZXvDj5IgQp+atsbHG5+rgJb1dCoHppsPOeiA+Wrt4bSi9M6syG5re1vvSsvtx98/bhPQ
	 HzAweyoiHF/mxcSMgqsi7v/PlFJemRugWkf2IpUzFqU6sXIXH/t544oa33DmxBk5qKvyq
	 seMiP6kdv9vhfm4uLI3rJIhGiGGTkpCsjEOhAStjw06mFLjlmJYLt+GjzlAeL0/aMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F268B606A334
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 17:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F268B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso624305f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797959534; x=1798564334; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=CufCONjVIblYr2SrUYrjT7Qvr4B03I2gB7sxlm8UfxaTbmXBuvK4m+FAw2+i/tyMmS
         bJR6efkE85TVJG2gDribkq5TyhkyPsM+66TdqU6LCkX9uE7NaQdVIRn2mVaxpf8CwQRH
         feJRTokqbZWe5uEnno5VT1lq1Ry56r2HT41dgEW9iW9igL8MmJfROz0A7xkSsJPraEdy
         o0cmmrh1v/UVG515lfjOm5UjK9CnfuRSAH3vNlgPckoL4INnjPZAf6DleA8n/6nAdarL
         tCfQSYW1FGdId3S8RiNJbKM8gkg3cB4stpbNJKabJVqr5vh5VYxEg5osOSvKXtnpnNQx
         K6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959534; x=1798564334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=Y5HGHRSRwXafxNVNgD0DiubRhPOZvGSiWBvjq8bHhxn7wy/W0menLJ53tTW6vjAQkV
         n96VxbKumI0rRiMALgN1XO1bmWzNrwG75QpLUdMDutuSFd2UatpYmtWhSCFVZNsVvXnW
         8DjiCF6L1txDgzk7meIVIjDjUBiAz7wuYcFKfLzjgCKZfmWr/2zK0F+VUDC+2jL3EJm6
         MlA+tGIx+pQvOKwnEZ2yjHum6j46ePMi+mLKhkcZxl3uFZidgAUjzVtP9cCUzcdh/Ymz
         VfZ0s71jJf01yz4WOfotlFIgm+pqWCw8+Tj1+5NLE1/oGfV41eawItFe62Wf+n9R/xkp
         Ensg==
X-Forwarded-Encrypted: i=1; AL+hErHzPrF9sEdajJinTflF/isfzta9PaXYh5iv4dtywMASNQzpSXfZuIe25/ilgMKvo0wOXlUGtjzmr4r0GIH2RI3hqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbvH5enAibK3jY4/YuYuDLq74psNVIaAk3E1WH3euCrLKXciB9
	aYf9R16wtboYJ2k1vmqRO2uqEx/gyBRlR6JZUFRiyZe/66alLc+360Mclm+KdBF3/CA=
X-Gm-Gg: AZFdTZfphs55DpSscX5k2wwR7ASSakooSQ6UjAlT/afYXcST219kEUfYrJdv3M4T5+M
	agQjVnToTRCtG37Ovv56J+waZDeq2MxdBsWTRpaLSlhYBSYyYBhqRTyjunUqPbmllyrc4R7NUss
	BZ6Wl6EWJNbpMvjUlaEOZaeZIzmw4qPR3/qMvT3/Mvcf3l3DkJf5JK0OA5TSUCq9um35LJDv/61
	4PotF5NnVH3Aleb8cA8XMQGEO8wkQxyQAcFMU6lnmWjX0tA8rpDONXLxJxZ+NClwS7easVyhBkI
	5HtEuvHf810pevRxvxCwfAYkTp3UaYc0gYhIUS8x0gAEcKpZm0OH++eScbDC6sQn01qUEMnZzo5
	ox6RvWt8UnDNHz6QuKBN0RK/3H1Qx61mgDl+Iz7qB2olCzesjzSMqKZBYdUL2X7zKLGHVSg3B/Y
	MtfQ9S4UXx/Jx6YQ1sAUPS71ACnCv4L9f0bGKRC56Sur1iE58Om/EjFyC4Lp/+B+onUCiDx14hQ
	VRI7FuEjqlIwBjzjXbYD7oD+Bys3AUQ4CHprExVKC20IAU8nvfTVNRq2vxr/BA9pnNHfsbpRZdi
	uEmZkwDDLxkg5sQzGLXiHhpSCTihzXp71kEPD7pbBUp2pMXsokjFoXI=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr17239525e9.27.1797959534315;
        Tue, 22 Dec 2026 09:12:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21039249f8f.38.2026.12.22.09.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:12:13 -0800 (PST)
Message-ID: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Tue, 22 Dec 2026 17:12:59 +0000
In-Reply-To: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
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

Hi Jiang,

On Tue, 2026-12-22 at 08:09 -0800, Jiang Tianyou wrote:
> The chip does have an interrupt. The Samsung driver maps one source,
> IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
> event. The binding describes the interrupt line, but the only child
> I register in this series is the regulator.
>
> I'd leave the line unrequested until there's a consumer for the LED
> event. In particular, the parent shouldn't disable the line during
> suspend when it hasn't registered an IRQ chip.
>
> In my held local v5 draft INT1 (0x01) is marked precious in
> s2mpb02_regmap_config so incidental reads don't clear pending status.
> I haven't written INT1M (0x02) yet because its reset default and
> interaction with the flash LED block haven't been tested on hardware;
> would you prefer masking INT1M at probe until an LED child is added?

I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
the other Samsung PMICs rather than special-casing it together with
S2DOS05 (which has no interrupt support at all).

Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
without an active consumer. That way:

- With 'interrupts' in DT: regmap_add_irq_chip() masks the
  interrupts in INT1M at probe and avoids potential spurious
  interrupts.
  For the remaining undocumented bits in INT1/INT1M, you can add an
  _UNUSED entry covering the rest of the register (similar to
  S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
  bits get masked.
- Without 'interrupts' in DT: sec_irq_init() already returns NULL
  without requesting an IRQ (and with your patch 1, suspend/resume
  won't touch it).
- Future child drivers (like the flash LED) get the IRQ domain
  without needing another MFD change.

Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
as non-volatile if cached) does make sense.

Cheers,
A.

