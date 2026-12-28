Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443418;
	b=OKHTiyAfoZlN77fbDT7X4qLQzxJwgFRodZUosvpXg+zRw0h0HP81OiQUvQEZFGZCZfHS
	 RIdFkSUOxlPBba0QOHmTq7s9onHDMWIsKUveUwSj/a3NrKx0NtP3A3khzP22L6zvX8yg7
	 hFYaKqGzEw3Z4ILXwJ3NEXG4nBNo4XqH3w37zDoC8EX+nmWRuT/s7264kdqum1eKxCDdo
	 lB03EPpfaQcLLcceh4tcpsAMG7eHq4ttPSEmD6rUuHmp6ENqCeOS2TThj5ALNBDZVcYLD
	 jI9cNKjuWJ6NoJLtoi8krbGpY9P8yopS9PiR73zroNbQ8JfSzYGefyT4WtWzrJbS++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443418;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JUBrO+3geZo+zkCUw2gNYBVVjU5Od+EF4+bI2y/DDHg=;
	b=MJoWPMj+F58eOsKXLQh0x06zu6b1UTAdTSJjrtd1rckxcWe6WWeiOLWYwU2dXIs/MWxt
	 82M9zk1VpbwxVfFI5K4rwmL/j14G9ygxjdSi33SbUe98GzSZgPwVP40BMrkmlEmy5prSe
	 DCuuTLq8005WopvgpNAryMzKVULEZEfz845gMYcRuyXy4y1lcb+aW2t9U3T5c876XmvYX
	 /jIpATSlgHj4Wss5lMt+di+tagxNStSe7XgUeL+vE+9j4ilAYG8sng2wgAl/xoG+kEBc1
	 feI9hRyTPlaFuxbPto87J2kJ7uF34Hxx5IH8NoHxT0xEHqoKCz1z8HOmcKE3JRc0jag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuGAaDRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CC6606A31F;
	Mon, 28 Dec 2026 07:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuGAaDRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38AE1F000DA;
	Mon, 28 Dec 2026 07:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443418;
	bh=JUBrO+3geZo+zkCUw2gNYBVVjU5Od+EF4+bI2y/DDHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VuGAaDRo8XBPkh3quC/2x1Aip0EAdrwmUwrdAumyKmsXYFx7VemQMOwQOar6uG18A
	 NBn+/Cp5/uPO2QeDmHhZWwGS7hQFM3teD7wGMEj/O7mX4GInBTN2w6mBACQIUtRmF6
	 HwQ8fGvpGKt6aLfeBuk8S2stWhJR9pRVRKa+lZXrVCPsriZMNCeDjHjNjnfvpH7dYQ
	 OmNU8crPoTY+r0AS479QuOLal9JZlPvAc5UIDYYIejqZmgwpIeXEHIkVVxsmj8mvKZ
	 gu3Yp04zisWmaprtHAT4YxB3ZNcgS1bbmqVhepbqLmUTYtixmF3lVGECR3CLna502s
	 qb2r0esIrd48Q==
Date: Mon, 28 Dec 2026 08:36:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
Message-ID: <20261228-deft-neon-cuscus-84ef8c@quoll>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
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
In-Reply-To: <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>

On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
> without reading a version register) retains both the LPASS TOP
> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
> exynos7420.dtsi and sound/soc/samsung/lpass.c.
> 
> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.

I do not see how you kept sfr0_ctrl untouched. Or what is this even
about. Your new device does not have sfr0_ctrl, so are you speaking
about existing device? But how could you even touch existing binding?

Sorry, this does not go to the right direction and LLM gives you all the
time wrong hints.

> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
> 3320-3332 declares the enum entry without a gate). For Exynos7420,

Drivers are irrelevant. You describe here hardware.

> describe the sramc clock and the reset-only dmac clock (briefly
> enabled around the DMA software reset pulse so ADMA can clock-gate
> independently afterward) and provide a full example with power-domains
> and child nodes. The example uses literal clock IDs corresponding to
> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
> validates standalone.

I understand nothing from entire commit msg.

Best regards,
Krzysztof

