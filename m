Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532962;
	b=YcVM6ggYLduyPQx/VjN2QIqdB1JUmm+BN6mzlA8iaRadngoUi1wQD10yjJSx2TT6rg6G
	 Msrni2GYl8g3IJjil5ZRQC7xWsYH7xJ7Iu9kke6xfjqGtn0po5HBTlEueHwt6b3MIwXU3
	 AeiUMZ/Ueu14WqGRTH3EXdGt4FS2gLMePua81GsP+Ezzof7ZwpMk53mKlxGhr1ynR0plI
	 geWF33WfrgR4BpPx/1SebLWA1gtnM19fH+FiRCSFmy6xCCJzpH10LoQ+jZqXStkPSeKLW
	 XnVYwHzJXkjvsteSxco8X9HO2Q7iRsXzyU5X+i0XFrVnbyRNzIctLYiXRw5LWXmELwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tiOVs9fVtxPW9QBaHAxS1t9GrO7p8INTnqYyK0r6VVw=;
	b=Ec2eGluIz3UlgT6MiKH+gnA5igMnNmMxWhPmcVafyxGq2iPz1S4FTR5Vsi+nvPfdGVyl
	 zp68Us121CUslJZ6LVBtdV7ys6HAlAWrjRMa06LGQOjDMJuIdpxKcRdvXx5594YgUC+HS
	 9mOvOYDFnjpF6b84I6A4WBBCqviLj76p9cZPI34n8/xexUdTWp53xYUYKl7nxoIysqaJL
	 ksSfzDHAE4Z+apEppFnhwYEmV8sLlrTbjY6vyJGzGRETgZNmqk1M6CGSWH/d0uD5BiwOt
	 EWNzsgX+v4gf3svUQ3q/MPAXrUPl7BcpiDSI/XLAttai8pd7uk6yn2x4ldjRHncgdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2rejNiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DF0606A31F;
	Tue, 29 Dec 2026 08:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2rejNiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02BCF1F000D9;
	Tue, 29 Dec 2026 08:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532962;
	bh=tiOVs9fVtxPW9QBaHAxS1t9GrO7p8INTnqYyK0r6VVw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d2rejNiPTbfk+CBZcXpvj8kp1QU6z43ol67NLAGGkRsI3Y7+yM8h7aB8kyvSiXkq1
	 TpgwaXbgRF9uBo95pizLya4YP0Qoa2Tpysz0LSjo7zU238DGOdZOI6v2NuE+Wg+JyW
	 L7oAhmKCYm8KPLr+JrkGfRY4ivvDu8fDhoC0ifQhgNdtiVjS79mGLUKf8cZQIjdYnA
	 bn16nElAWyG4WKdyZRILDtSCGRpY3zj/Ff2ttvDWwTmz1fFVVHrOWlXzCAZwupXvvK
	 yVy0ih+abHjYoA1qT6eG7kZcsC266fZNJu6+dDCsYsfWO8lrDyMv2wB3Oa408xw5fT
	 6CIexbsvn6DMA==
Date: Tue, 29 Dec 2026 09:29:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Trijal Saha <trijalsaha2012@gmail.com>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Marcus Ramberg <marcus@means.no>, Luka Gejak <luka.gejak@linux.dev>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro
 pinctrl compatibles
Message-ID: <20261229-healthy-courageous-uakari-6a3bbc@quoll>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-2-trijalsaha2012@gmail.com>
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
In-Reply-To: <20261226165841.95848-2-trijalsaha2012@gmail.com>

On Sat, Dec 26, 2026 at 11:58:37AM -0500, Trijal Saha wrote:
> Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
> documentation. Like on gs101, the registers are only accessible while the
> bus clock runs, so the clock is required.
> 
> The pin controllers of zuma (Google Tensor G3) have the same banks, so add
> "google,zuma-pinctrl" with the one of zumapro as the fallback.

Naming feels odd - I see no "zuma" on Wikipedia as model name, so
probably you wanted gsx01.

Anyway, please provide in a reply the link to the SoC patchset because I
cannot find it in my mailbox.

Best regards,
Krzysztof

