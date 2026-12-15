Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340757;
	b=iKylE6A+DeglodvPYmLGbNR1TEbFv9pIOQkPJcoHo0PT0+8ieWCKJFLHwg8KnzLYyKDH
	 Q0BYtWtj6xH6nDJpdt+0DF4CxnlOapEQk/1lvobihIa/b6fX/kL11qdVJzpoeZu169mn0
	 NNmvGGEYBWL2s0bf2Wk7DEUB68UWmG3CbvNScWKCQr1NPXCsTXUfyLfp5MbAk3CXWfCPq
	 5n/2mSdeBG0GD75RAVaV4414g1fGduXJWsXUbZUjhcm32cztSx+MgtkJpgh+0g6h6rzUJ
	 DUgL8q9xLUs296mByHPnjUV20DAYimDvy1uqcZNB1BQ0vMQqX3rZZXDQ8MQwH+wOwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
	b=1IP6ce0nRoVd9dp890/7jfjeuD7A+u4rIdojWaEFpDmSE3jVaOaqy1OH+xMAHoaXQAHh
	 1K+YAnuV6vrzFhMwrbi9QGmiKasisXPAXoCG8/yIsr8wcRXjp2DE6mzM7mxSvhgBbT3/1
	 2CuAoyJK504ydPXd2+xhRno1/3mHPOqXj+He7jNrSowoYIwKEHnnKnB3WXggYbMQAXvWl
	 JcU2usZsIUnFpAK+dOQifTBTlzjQluYIcy6V/2XosgMis4NaLdKeGUMoTZOglzjh0XyJA
	 8UFWcT3NEr2JDR5EIbwZ96hHV5v6R4t1QdQ6Q3OZNaiWPvlIwoemF4hn00R6oWgNLVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F4C606A321
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 13:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F4C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55435ba668so137081966b.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340755; x=1797945555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=zS06TX3odpz7jrvpI905ndLgmadd0xhgpH1HyASSKmJ3J3vs6nOqhL+sWU7nhb0wjy
         S7kLZzK31UZt68SknhThm3TYj6hKk7J3nTUo3/VbSlnA1uo+FX6iADJYuhG4EN3Tn7Nb
         KYiQb/JfyjincnqO+S0pC7YIkOGvkGcZcF8U+wiu7dukwjtaQLOm9/c0Vuj7DbhGw4J7
         z3A6YESBh6ksntr6/M5JBwLH/nub76Ut4IYTEmheVRqreSIHLp2L30TV7cBvZcahxT8p
         colZ5NRFqCPmAnY2BFS7nVknoQrm+P/ksDEdSeP0Ji2QdKcPFSOX3MyfmdF86snw32E4
         febw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340755; x=1797945555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=FfzGGHe95pS6rawyIt3EkXwKXttGEeVJKNyO3XdEXUVr39j8cizzc48Qt0bzyC31Zi
         6Ls8jwMtEItGqy+LW+ITpVvyPTdY6O7njswwOuL8VTNDp7vNBmIpPxZp6wCZZcDoR0pl
         KM+Ef75sy3DuHrIxD4i5y2cP53cAnBdmjerpx+wdZJXLQN49MrrN4cMKG6E7tP5UpHxc
         R3Ej+JSpWcMskK3ue3RaC8CDM5U2dImearcpuANyi3cEgRD2KGItVsqacKzyGr+Z68ul
         ITzskP7JOsKmcDtFrcvlCNAoH48gsXKht1agxi25LBcIStjDu9M68/QaESPg6DEJGRE+
         WdYQ==
X-Forwarded-Encrypted: i=1; AL+hErF8JgCeCLbz+8iEm9ec1hFNgRJpM1NWpHCFarktCMjcSH98JaR41KR3fKXO/Nd0TPNjli7wZe3ZSUGixIeWc5koLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFa548zkAbaiq51+OGWPp/spyojb3SWb3bjnnUowB4wARSkd738
	6EE+qY2LO0r4YwGStQs4ERXUEhrP5pLE0xJNnGYtDTMJgWiL9IUEpFc3bzPy2213CCc=
X-Gm-Gg: AZFdTZfARFNZURM81EZgmEdcGlru8wofsCMPCEg98BmyLRrRuoH4yTNNVI+ZXH2RcEG
	wFdw5UGbl1TT3RINa/3o4ab7RobPP1W38JByapyz1kNleWtFcMm00kEYMfyuhue03DTM0xWJjxX
	LFKWCGkGMI9/aIJr1dWue6OqqRPY2IzIMvMmp0hqNvSXR//Ph6t4542o8728/ClRZwHsa9eIUfC
	tX3migkoCowM99pNQUVVVHYVIIc2kmUVwhTUxTgVSP0h8PkD3dvEpumtaV5aAphQIlhFBat1ByJ
	VBJYt2MHeOAiButApTZuVMBVHAKqYiGPTQ0TyZTGNBrUKCpZfaiw+xAOB8l+21wgRDUM+Dq11CQ
	Waw3tSC3IDMnR/U21WGJNTO098S5ZGE2N0Kc9KmJQgYknG5EebJ4ZBAO5nVaTbwR/3NWAs7kPK8
	QXEjOmBhHVr4cPjALCM8ZRGlaft98gdhrDvVpbSahqPGICCrbXH4jlVIrZ2lMhbw+iQdC+GwImx
	1yopCx5bTBIorpQmaOY2rwS/x0noCHY8qO2Hy0mT1WCad/ZCSdNIPSlAV7+b3jU9g4wQ+oxSJ0m
	do36ghzIgL3vhkXOfKSHp+BSGw1s13B1tWEWOx0=
X-Received: by 2002:a17:906:f51d:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c564b2a4bf9mr194353266b.24.1797340755292;
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fdf5sm3776142f8f.3.2026.12.15.05.19.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Message-ID: <aa3757dd-5c23-4da5-b30c-154218c9115c@linaro.org>
Date: Tue, 15 Dec 2026 15:19:13 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The patch shall go via the Samsung tree:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

