Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845334;
	b=m0OBeN8iqTmolyUkHSUhaUfbeXeb60n8/kRYmM5MgfugGwUpl9zK3CUYVso62X7jlTiK
	 q66yMjThOht+MPPNsvOsuXNkZGkt4z6B4CdCu9XG1zuq4UMk4ffK3uGfJE5CBjO0n6q/T
	 3OnS28Y+jFwITbEfDz6BuEtmlGtQBsu4UH82Onb7S9j4KlB/C5JY9+RuT+rCitDlc6FX4
	 8bfdK6T43com+6xZQI6vEwmp6Kza0/+4Yp44vdhXVgFJnug4Y6fhvAlzlkHJFSLkm15eg
	 uWflljreqMCFu1q8fpWAmRFGutdv/oSqJJcnQQkgUM6h3J08+fJEnNJgNcHMNXfDGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845334;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UWQ+wypWbzyi5G+piWsszCR/xWnFiZekMLBAhZSFPrU=;
	b=Nlfar/FgQJHhQoK+uzRqPWpf6BU33LPAPrqECo6EAj416q7h0bOtBpOsk5hsXFkIPtwP
	 wuZc5RFKcjwG+PfAXUJpvFV4ZQs8hTguV/wvP1mjkkY02+0kJuJFvPt2m8I9Umjw0/1Ju
	 XFj9mC+Lb7ISGjXObi2/ryCRNiQp8SvFlGb0hPDA9jyl6imlwsSBxqJLYGjwu8umoCxbq
	 eeg8su2DBlrdsf4sdw3BOPiaPt0KfhFTnNXRbiPT1NvB+g9YSRFXdFWpkWJILiW/M47XZ
	 2NE/9NEj9tXGemAHW+87572YU4w/jHWvzNpRrXELI97g9DbceB8KrddjrkihNwKVRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElKI4amt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7C4606A31A;
	Mon, 21 Dec 2026 09:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElKI4amt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92EA1F000D9;
	Mon, 21 Dec 2026 09:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845334;
	bh=UWQ+wypWbzyi5G+piWsszCR/xWnFiZekMLBAhZSFPrU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ElKI4amtVkxDQ/jAP8B9An8IwetyQmC8ycVZEeXDgds/BkaQI2OVoQTuWod58TG7e
	 Qn2HH5l0ckTRWQtOSnweN5N+bEwscVh9rc7jB0efWD+QXLtAmrB1rAIJEC34GwqvF0
	 3x5z2p5RsBn9cDgkIWN1EW0joXyk/m9q7oalNAEkjeKfVeKa6j72t/uvA5JupKkRTE
	 fx4WyUx1mLrEVo2l2UY7CIoOTEy4aXUL1sAoA/R9B5pQAgZrbQPs2CFSWFmDGzObQP
	 YTzPOeKujON5lE0Kh6zQMHY2+HKaW0vsQrWqymW8VJeVAPjPMtsS+kmd5eMlTqi7L8
	 pC9M1kEKXIPuA==
Date: Mon, 21 Dec 2026 10:28:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
	bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, cw00.choi@samsung.com, 
	conor+dt@kernel.org, linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART
 and SRAM clock IDs
Message-ID: <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com>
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
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com>

On Mon, Dec 21, 2026 at 12:34:52AM +0000, Jiang Tianyou wrote:
> Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
> clocks and the audio SRAM controller. LPASS needs the SRAM clock
> alongside the existing audio DMA clock for reset. Keep all previously
> published IDs unchanged.

I do not understand last sentence. How could you even change any IDs?
What is it about?

> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  include/dt-bindings/clock/exynos7-clk.h | 6 ++++++
>  1 file changed, 6 insertions(+)
>

Please rebase on https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

Best regards,
Krzysztof

