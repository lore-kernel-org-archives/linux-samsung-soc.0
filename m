Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694649;
	b=YflCUr1Wcc6GGkG0tZW4MZPhk/wUtddMhLqCcupQ/h4KC8Psg9SFbgzYLxQv878ryoJC
	 f3Jv5mG+Dn+xkTbMafWYYXyrsceqxCwEuCsDvKqNxahHhJammzKVPwz2IMBv8TVNjXyo6
	 nRjykUfQmRVmI0NqMQVKar1rGFOtW8Yd7NDlYusFJ9UFbWtCmj1NlgXbbYkCrdqWh1lXc
	 ySwRIfFfRm5Man9XWG2UBH0iIKx5gdyy0DK7iV9mexkmQ6n3p3t8Y6zPy43qYXnnCF5QX
	 yB9e4Txt7yA8rAwuPsb5ztbHqVlS4i3JB/Z50LL9WNUO37fSFK0YFExU/mu6yzog/Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694649;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MLvYK00HmbkkoO31srCjKjmyEiaB5Zf+AxxWvvs9W/U=;
	b=5tQajHPlThQPPXZGe9IiWJF//N30HzrWgqL8ul1y9cAoqeAasZWvBzrMh5TOlY4rWTe+
	 tN4bi8qCRqLLXzmthdXhGc6yikOJ0z/7Va12HSa2F+cguEkKS5X2L0IwqAC3ljoPrEo46
	 8UQJg5cI1lU1415Bjd01UYYykXfGRg+obNVdoTpchfJ65Zth3NbRdzMY291cOsPlCGl+y
	 o49hsp87r5Rm+Wj/DEqgU6CpICm7u8GAQyyds6XstcVRxMSr/ektxcIn8R3gddpJ6cWVA
	 pmAO+f0pX2oKFtMK68k/a3RBwTEF4rwQo4kuDo7eshWxQJVrkCGF+97Q6LtN+CYkIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNcwTDTA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0160D606A32F;
	Sat, 19 Dec 2026 15:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNcwTDTA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1806C1F000D9;
	Sat, 19 Dec 2026 15:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797694648;
	bh=MLvYK00HmbkkoO31srCjKjmyEiaB5Zf+AxxWvvs9W/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TNcwTDTAMIbA40//WzT5ZP1bCI4B3jRfJOaRcGGGBaz6QfSsGS+EbHUZJ6x8dz0HK
	 P/qoLUWahEzFQh5lAAFMp5ygA3oqpcahBRhxeYmZmsPMDkvGyZRncTIhWfk/karWq8
	 KNaFoPY/O9F42JaCsUuyEEj6Knt09hN/jUqQypXrT6yRgvYaE4RFDqDVfgqSmrFqhu
	 d81fEF2HIcuLAZvxBF5XyWNl6KnjtxpPg1mdVgs0Vk+4x0R+qgL6eXpTtWWu6VxOUX
	 wDL0jb9VONhUApkqCVXxHhhcPTTH4znoB8d7v6l2h9vmREf8PMpKN71DBKj/BeSRZv
	 AjpTy6J2fTJ4Q==
Date: Sat, 19 Dec 2026 16:37:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: linux-kernel@vger.kernel.org, Doug Anderson <dianders@chromium.org>, 
	Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, devicetree@vger.kernel.org, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, linux-samsung-soc@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
Message-ID: <20261219-immortal-successful-swine-dc8b55@quoll>
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216094143.440240-2-vamshigajjela@google.com>


On Wed, 16 Dec 2026 15:11:42 +0530, Vamshi Gajjela wrote:
> Document the device tree bindings for the SmartDV Technologies MIPI SPMI
> master controller integrated in Google Tensor SoCs starting with the G5
> generation (codename: laguna, canonically written as "lga").
> 
> Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> ---
> Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> - Make "resets" optional (not required): Tensor G5 has two instances of
>   this controller IP: one exposes a reset line to the AP, while the
>   other has its reset managed internally by firmware. In v2 I had focused
>   on the AP-reset-exposed instance when marking "resets" required.
> - Add optional "interrupts" and "power-domains" properties.
> - Update example node to spmi@3a1b0000 (reg = <0x3a1b0000 0x200>) and
>   include interrupts, clocks, resets, and power-domains.
> - Also list google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
>   MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER".
> 
>  .../bindings/spmi/google,lga-spmi.yaml        | 68 +++++++++++++++++++
>  MAINTAINERS                                   |  7 ++
>  2 files changed, 75 insertions(+)
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




