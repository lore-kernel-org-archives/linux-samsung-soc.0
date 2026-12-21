Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855345;
	b=3nDlc82wZPiXTNCFtOegQEV0wYNJsUQdAseCbW9SZkAlgD4EmoXg9rbf1zZXcLNDqSi4
	 ZE0HvMxshsGsi+72gBYqbfx11j49aEpfGdbRaRhqUvizTNctnLG9Vfyp7Cz3MwVfJETae
	 yUnCge2EL6D6pT039znurAftvniCGeE29+KorO0JHpuYs5MVL6iiOtcFdXAl+15ysKA6a
	 Pn8AG0gnNq75I5+3ML3SoEfdGq2opKR5feh0MpxRJ1LrXk17eh+U7pqdfurXTloWcmFmr
	 BuKlfJfZEvlnFP1OUsym8RgOPNQzurYDhyCulS38qjv3OE4GHE0IX7oS+wtp5xPjxnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
	b=W/wRBs1L25RQPxKumR2KjDBJkUa1s5Yqjkvvg10sYHkM1Y67DK33qBuNXt5FcYTLIUsG
	 iYdtV+YM2T3ofzJkXaqjsTDOdqRG2ZGI6/WfiAv+i4qp6npVeFp0Xlb95nvZ+VJZunSov
	 leluBE6paUDqjy/EaAAlBi480rGmqa+pKyZPovorY/pPad/exQfqJrS1hlyxKxPMLerH6
	 GI5x6dXubYZotA1QgIwsfSq92e9XO0WuwWSkzX18ZqIQBUFb3DOLA7wDqN85jjNAiyUZO
	 rwN9t879Y/4qRbIzZ73swcMvYO80BpBHJ5LIay5WOxahxp/dC2XNTnS4nFD3M7IQMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4CE606A333
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 12:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4CE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso8222415e9.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 04:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797855343; x=1798460143; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=p7zwx7gHc0UJAiD2mICrLgCwuBq4wVizyT1DQ17XDIEiBKzdGC9V49+mJURZcDA69Y
         tGa/cX6hjevTTsu21IABQEW/FhdxaozpNsj4c2OT8eKNCboqjhfeGX5E+N2AB2hXbBg3
         26upPNVEX4UdyAx/Rp8sKOwVw15zdq4si0SmlQJtDbQOE53kqrtTj8jPj7KN9g7m+hw3
         htVW7FQBxYtoSr9dTEXX72bUW/uldUjJj6WBlKIAc7WdaSTmI5LHbmDEy1CGUZF/u3iK
         90m1Qwd+VegtCoc/xtrgBVHqS6sayFB2KGb5Rbl6NlwrddxVqvnx7lhAB82foj69ntip
         awGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855343; x=1798460143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=ysh86Z+xU4JPC8auqUFOdUgdQTi/O5E5IZFwn6QuDjUPgPwCmc8Sj6lKNTDTaRs/Pq
         kdL4akQFmwj6jeoGH47Aa5r74f4Zh2HAJgdvlCKqD46uKT/tZ5Az/GmZtXXqu81CRSMz
         0p7tYVvU26aJaCeByzHxF7Q89neSqpL9cJG6CgvyHYvL8+0yuW4GK/4b/jXi0Ufgjia0
         gbCj09T/RtaGBsnfQlSez50pdaldE7TK3LwcR27Qytr9zReke643ZcN0kkJ/5FRGppNI
         KKPmwmOjaoHr8q75c7MhNunWzwUnmkdplImGUNERAbmooiUjyhg3+65+MvFD42z+ekrs
         EAZw==
X-Forwarded-Encrypted: i=1; AL+hErHVN5br7ZRnA3cTHxZkQkQfyKqCty/GaNc1+Pqawv/0mogMzc7XlziceDgLuDQjqa6lj/5UFVTLOgmhbEPjYDlgcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHriG5ew9JtpTTV04N7G0FVJOWZwIE7QT4FjNpPplJFsSzn0DQw
	U7afGzKj6pWXnFsXOc4iqISoM5j7aovhhA8cXCvMMP078Mt/xj1k+Y8qGAxe95oj/mM=
X-Gm-Gg: AZFdTZf5LxiYmh0ORTE68DjMMsQrPkCMvGJ78RShL0Q2vksXOoReqXkwQOjgnEBHIxX
	8fNPDdMtztzxJ11ndtSpg52xcwQ5BWtHp2Q5I4ZENUCaWPnRIx76MvZeAqpBBsruWMk1PstgzzV
	bVv87hjt+k3LeBDOl+GVP/01CHQqM+c7i95E3R4d0zyjkH1h3DD8DzJD+LdTm+FIx+wnZAS4Xde
	79orRhDJPC3k8maa6j9Tg4tAJLLMDLQaYFD53F51Xzc3ph42TCfBMsDk0VwMb/2RE6QaGbJUHe9
	o52FWrx78q+djaxgTkJYavARYuFnf+pXlVcMfuHd0NCEwuqRdsOz6+qseYkTrkxOcsGTXn1IiYr
	kvyqk8/zLR3StbsrmaU2KXl55XWNCWotitXm7AlCa/NBKs5gWZ+n70OB5qmxRVRMj4+J2eDjI95
	KCbM0tDfyAtrteVzkEUQSqsNcauiE06hq/QPN6eqyouz3yqnF8fZyfP3Jl+zxzX1fXaOwpJgWNn
	ZQ/2FdQ80XiS/2wc2PXAYx3OIb8bXeuS2H3K2sRJ1bKfFZkcdqs82QloLORbAUktSDfmPyn6UoU
	b7pT4p7ejaneaT5K3j3q2pWZavTo0rmytRKkimuqpbqEQsiWJBxQm1Yf9Wuuf9Ww7IEBAQ3patI
	6
X-Received: by 2002:a05:600c:8287:b0:4bd:c7e5:e458 with SMTP id 5b1f17b1804b1-4bdc7e5e57dmr20519605e9.35.1797855343064;
        Mon, 21 Dec 2026 04:15:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm130454635e9.0.2026.12.21.04.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:15:41 -0800 (PST)
Message-ID: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 21 Dec 2026 12:16:27 +0000
In-Reply-To: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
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

Hi,

On Mon, 2026-12-21 at 00:35 +0000, Jiang Tianyou via B4 Relay wrote:
> diff --git a/drivers/mfd/sec-irq.c b/drivers/mfd/sec-irq.c
> index 4286280..6f5d2ac 100644
> --- a/drivers/mfd/sec-irq.c
> +++ b/drivers/mfd/sec-irq.c
> @@ -487,6 +487,7 @@ struct regmap_irq_chip_data *sec_irq_init(struct sec_=
pmic_dev *sec_pmic)
> =C2=A0=09=09sec_irq_chip =3D &s5m8767_irq_chip;
> =C2=A0=09=09break;
> =C2=A0=09case S2DOS05:
> +=09case S2MPB02:
> =C2=A0=09=09return NULL;

are you sure you don't want interrupts?

Cheers,
A.
