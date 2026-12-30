Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637292;
	b=nyuU6QBe4J+Rcpk0CpkyWn/5ZdzbvaRoucsx3OEFIh3NxGRWIDeoyaQMCN9M7QxooaKO
	 w7qKoovTFK3QR+xxAgRBoP+84voyRWEI2vIEMGBJ4Mow8BRmZ/ZJwoSxc0yqtx8ReW//C
	 TRcf4sDrT7FQsoJh15QN1Li5FyoU2kyxyO+qbhxwvYon8mhkn+6OkkagqkmekptgfKZyh
	 1rK5dJ4uMRs+7lzg729Z4qbXOukQ+ln4Fkr1rVxFs4Mauv88fFaX/qW3q2V/e4aSvx2VQ
	 JE+Pl8B7n6CvFdR99w1XkTaUl5EsTiI1TuNvY83L/ThIkVRtnwIe2B27qFGEDqquKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637292;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=K8OUNNaJSPxgjdjnSKbIE7d2p2cOksSza0164rr2PBI=;
	b=ctcvzd9WA14Wzv2Eof/Ydt9GTak/oZmMgoZ0W1xaCGC5+sWEMP2quL1syIl7Ovgo5OYa
	 gJXzdevBy0PSAoFrfB6botk2dbH5n95jpqOrHExHD+CTC7JiqTSjBIrKU5k3S0fVdQ9vw
	 gXkNKP/zTvcWDNylRI5lbjinCpscd0curxwVHnW9ovI58y3qxmi4x6SQTY7lL9QQ8ge4V
	 puKZhXmrsDYDfrF2voMThLuXMJmVNYxRRCK4HX2faQOnw/tY39GmD+dSwDwrSO3eZ7327
	 w8i+a/L0SM2cYZa270E9FYZV0nOcPtp9+9xHvkVD0KXrzS4Y7paKCAU2BXe2xBj/F/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly963pKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C97606A31F;
	Wed, 30 Dec 2026 13:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly963pKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 485331F000D9;
	Wed, 30 Dec 2026 13:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637292;
	bh=K8OUNNaJSPxgjdjnSKbIE7d2p2cOksSza0164rr2PBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ly963pKYUL7ib2xmOR4YJM3syqsKKkdYZ/SkJk62pNDfkHT6U1xHKY1Did/6yVHc/
	 JTs8xbdYL50t7i6Tkp1Efp+k+hD1ke5IqOUgxXNEyZvhNDHlXol1z/syTx1u3ih5/8
	 +NU2WijkYDuAiYCVGYDx/W+Hrx4UsRcseC1/f5/4GX+2hvTDNthXILK67GwPmFEK9j
	 weydYsYVZp+gwRABEMjOwIXvU21d3opwspT6yPWbgivkCtU4WAEgMT9R27rndORRn5
	 nQ9R/uEuNO9fy/pkofh9AqDjKdUt8X7w9ZdnTM4iAFl1yZ/wGdXA7d5bcCpU/pM7qE
	 RgPIe7FFT97LA==
Date: Wed, 30 Dec 2026 07:28:10 -0600
From: Rob Herring <robh@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v10 0/3] dt-bindings: soc: google: add GS101 DTZPC and
 PMU power-domain bindings
Message-ID: <20261230132810.GB3105846-robh@kernel.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>

On Mon, Dec 28, 2026 at 04:46:25PM +0000, André Draszik wrote:
> Hi,
> 
> This series prepares the Google GS101 SoC DT bindings for power domain
> support:
> * add the Distributed TrustZone Protection Control (google,gs101-dtzpc)
>   binding,
> * split google,gs101-pmu out of samsung/exynos-pmu.yaml into its own
>   binding file, and
> * allow power-domain@ child nodes under google,gs101-pmu.
> 
> Dual-licensing request (patch 2):
> Patch 2 splits google,gs101-pmu out of GPL-2.0 exynos-pmu.yaml into a
> new google,gs101-pmu.yaml licensed under (GPL-2.0-only OR BSD-2-Clause)
> per DT binding guidelines. Krzysztof Kozlowski and Peter Griffin, please
> provide your Acked-by for dual-licensing the copied and moved lines
> (reboot-mode, syscon-poweroff, syscon-reboot,
> google,pmu-intr-gen-syscon, the reboot-mode pattern, and
> unevaluatedProperties).
> 
> Merge plan:
> These patches were previously part of the v8 pmdomain series [1] and
> have been split out here for the Samsung SoC tree alongside the
> companion series "pmdomain: samsung: add support for Google GS101" [2]
> for the pmdomain tree. Both series can be merged independently in any
> order without an immutable branch. Applying only this series introduces
> no build, dt_binding_check, or dtbs_check warnings and leaves existing
> GS101 behavior unchanged. Only the follow-up GS101 DTS update adding
> the DTZPC and power-domain nodes depends on both series having landed.
> 
> Link: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org [1]
> Link: https://lore.kernel.org/r/20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org [2]

Doesn't this series have warnings without [2] applied?

Rob
