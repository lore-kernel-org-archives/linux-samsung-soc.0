Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578292;
	b=voQDt3fqTd7fOMKpzwpQ4K+WS8uB24kQog1Piq6MKeXy88bHyH5FhLHLhYO1UEKvdmp/
	 ryh73SnAXdue9Xp2EylQjn33B9yYS6XqQs+cckvF8gPIlbjW/Avcvo1NNcGAQU/KtxEco
	 u2vp0xAa7nYY7HqWaZK5nxjOdrC9u0ZFYpO9eiG4x+JP7o/z2Y5nRqoXtgEYA7P4+EvGd
	 LxA1YBkFIi/7KdVyUVlDCCPlree9JWBPCMQ9cPl71eAQPLOdTHHJuZ9pBeHcAuFywFPvG
	 6nFVUHx+8o7ThyQLrgXtLIYabRXkwibjCoM0VfyZ3WqhNRn3mhmNW7LpipYhEL6g5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
	b=h0qCzccAgvfaCaEK66MRchSFTZnE+M7oArI1G5R3GL1KkmI8mMRKHaxDLj2+JqqJ73Yc
	 /E3qMZYGR7avDs0Oeq4lE0kfvBJ3ewi/g4TvPJLeSgX7ycPu31o84TfhhdKPuR3TIcM2W
	 VqAW2fLpyPeWiCymfRQSFqYHigp8i1AhLFolKrG/xUMA5oNJTIz0to0Ayx1vzMnkkIJvt
	 3IDxQEsa342QLzxo4rp8cHsRPQuewzNDpYGDgbWocZuiGgfSLnj9L4Fig7N+6t54hSNiI
	 o2Ygz/2JrwVMSfsazmHK3fNwFIQnssp6TyIbicnmuE4IsLeZxN5Gg82keQjHoQbwBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A49606A331
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 07:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A49606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1137787f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 23:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797578290; x=1798183090; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=pVpn+zxkfpM2Xtc1y4DHdXZ1S/vr32Yik553AubcQc9HGWDQ8y4HS934WrazewrJ+e
         Brw1QDXkeapQfCoPOlNvIrYeRWcuPgiUIIfW92QPiaQBP2dhrUnHbuwxGJ9NV90Vjd8j
         4AtLyWTQSTXYAKJoqqJQTZTm2Wga2GOmI08n/XmQURtYXJRpARrf5HiP7m6nJ3A7g9fH
         JC1yxhB835geyR777LL32mj4HMwxWpLyVnHU9xS25oRiMRQAo2SgySUIQn+qrNjlcFLw
         8kK+fc2YH2sdtgsw7MjBMCXZuYXnvuRlmRsplpHLX4shVtzdTu1/L03UkWhsOIE7gadL
         TCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578290; x=1798183090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=KxrE0ozFdySNz9jdmyQXwjELYIECHRjqaAQnAeTzEARA3dZujeXmWOjVMGa47bn6vw
         3GBO6T3KrknDVmlAPKW+pDPXpXQIpjNdW9w11sTLH4tUITcKHvLV7VwNI893Vvihq65F
         cbPU/X+x/wkJ2gHv9FiyXD1ADSPwWwbU5wvWiZ/4vtfd8T60tJFAg9J3Ly15o9t6Y9m7
         +rdUr+zDQNUD/XXnl3wlU19s+mnOn9/cGRiSs2i1YGKvrMlb8Jy6JvliRjh/d7mGUQR+
         oPbSQMnYckWqwedrDns9yszrCPJwL+3ApZ02TPg4KUGSHbdq0/xy4gkxXoU7gV8VMyVP
         rNkA==
X-Forwarded-Encrypted: i=1; AL+hErE8DMAXxDcZRWHdyp+Ug1wpa4rl22PyPpiAtAqYkevt2t302tWUFSW+R6d7MIWXy4LxgIdFpjLquQys5aWrAJUe0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKcdkKwOrQ/wNfxDhzsJJl/KPbW6o8tb7tO2wIP1OpLcUS/X5K
	LgRTTDDPKKZ56l2pHGm8BH491rXSOUb40vO3myZ4DxHiR0aPYwx7k2UT1d5DdUvZephTbuzMep+
	Kih9Rv70C/Q==
X-Gm-Gg: AZFdTZdjRuVNS52ms81uOpKjkzm2ZQfu3sNByAdKfoadx/ZbTs+j3GO6r1T/M7+Lyh1
	Vb30m3C81WglDLTTqBGqSYO0LhPAxZ2zFUw98dBtIi/XOGtUdTFQMdRTL1CSAPCQoe5lZpgFaH2
	wx1Dr+uewFgrdQO1OiixUoApxIBiEbATLNziFPHxKMc3aXWWakkudmLKLXq16sjlKBl7UCul31k
	QZ2pxkP8EKw0gv7tzz/dCN41yeiRwzQjRDpJbPZkdSSN6ilW1DcgbSvvSqvCjvALLitufSMDThp
	a2JOnaNivN3AG19HsD7UwXuBitAst2kWQP8FCgGwgoFOdzwl7nYYzsx9JYFN4jk3h5VfL/3E22+
	KoW+lf+NVEfr1KEYH4IMcMgdGzlKIQGVK2GjhmNsuqygMo0gGkYwvVApZkJptWXu4XorZC4aQRM
	o4uYhMr9wVXxbHEPhz3E/cxg3+9LruJ5dVRcXLm7KdtoRH4HnglWTpetEnHst+STVkL13zjgpac
	bfxTXNudeyL946s5S5pejWgAywb6SMHsqFuOrjbEaORf+MGoKN6d0ytX6txBy1FwLIr1coFgsU7
	vA+q9OLV+v9Ctpq+nOVNKM8TJoLJuQxacWcht7V7zCPTx+XQoKz63kaOBYeqwr8p5/H9WaXXRHw
	8
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr58858425e9.25.1797578290109;
        Thu, 17 Dec 2026 23:18:10 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm16518380f8f.42.2026.12.17.23.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:09 -0800 (PST)
Message-ID: <658e25bfa6561bf7c7eac1dcf87faed14da9784b.camel@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 07:18:50 +0000
In-Reply-To: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
	 <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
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

Hi Andy,

On Wed, 2026-12-16 at 01:43 +0200, Andy Shevchenko wrote:
> Nice, but please, split this most likely AI generated code to a few phase=
s.
> Start with bare minimum to support one type of the device (I see there ar=
e at
> least two supported) and add feature-by-feature in a form of a patch seri=
es.
>=20
> 1700 lines is hard to review from scratch.
>=20
> Also make a commit message readable, and not a Dostoevsky novel.

I thought it'd be nice to have all the info. Anyway, I think the new versio=
n
is easier to digest.

> While deleting the code for this email to be shorter I briefly looked at =
it and
> it is not so bad, but due to length it's hard to review.

Thank you for having had a brief look nevertheless. Version 2 is adding
this driver more incrementally.

Cheers,
Andre'
