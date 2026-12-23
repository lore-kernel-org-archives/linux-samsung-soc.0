Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021139;
	b=aBPSKbZinH6blBYOaOPJvgwVPdL8Uk8ZW+eq/DGFRfy9i0NRiLeLfMg30xEWLUjMnjHn
	 cGg0R1l6hFF+G1v/uoEIn3T6rCYJD3eDpTXMlCql5tIIKhkRY8DZfe+lITOtm9buYSOAY
	 C4WR/T1rtEFmSXl+SXG9oKQr1BvdM5TWDE4a3luT7g7gJFX4kO19+QqdZK7qVrsKlSN5y
	 68lIP0fiKWQQWKFMB8nd+QYduSG56UAw1E04b1P5bVdJxuTrwMUcsXq2bVdx7aHBpJAiW
	 G2O5n/AWZMzLCJvyS+oYhgmoIYiiRsMbB2ZRZtMeLcJPUxDsAgQ3xp66+qYhEs0RzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021139;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=B+lmamW/Tckl0Fel9uf2L28ZlXTEw/MHqeVY7T9luPk=;
	b=zW/QraEIn0yXvvVfx2BjAO6ax+4BGgF5Wsugq8RFC3p86Uo+VgJModXhn0GzNbm1KY0O
	 y82xraXsDlMLRCevxOOPVO77pCFIKEde9U0d71ehYBv0iJD7bZiYM/i9xoFpMiExPPony
	 GjwMJr/p/2MlynCt9tclKtzhoXrsrwIoYhtWGzpcwXPxTPRhV729jaU6yy+jMo7pGXD/c
	 u5Lbd+duet9ChVc+tvp4C6DfmAwvKi4pXxXczinfsrOi+XEAd5EZTVlehAY2OzdCfGekS
	 Vvf2lO0X1czHshwP4lDbjIWg39K9coAGXqaLOE8dEyXunsQqfQhRxdNWiOZMJl5EX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFZG3sCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66827606A31A;
	Wed, 23 Dec 2026 10:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFZG3sCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82EC51F000DE;
	Wed, 23 Dec 2026 10:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021138;
	bh=B+lmamW/Tckl0Fel9uf2L28ZlXTEw/MHqeVY7T9luPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LFZG3sCUh0nrYYHsRpnrG0NpCW/Sf7O+W8jfUE+uupILt70JjCm/qX4ubLpdipQdh
	 Bv54QwVkcWbvbXBT1QkICgQPcjIHGehB2A3U55wlGOSR6MPUEAfi99Zpo9+Xafrc/h
	 Tq6QudQxfYl4U/VLzmcoae6/dYGXvlgasQGACEbotEYDouE4BI4WmOPQjzozrw8MQB
	 tSgCgJTiAcEBFD+XrUzbQbLB2xgseKKU6RnRdoUaAORN1BNbj++hf1gnMWRCM4oIkX
	 E79jaFmg9H/3m4c9nGDKSbeAdmxbzW7UFxQAa6w5o6zWvcnLOR+MFzJe4Vtc4e4slX
	 +PDSxRGltmpOw==
Date: Wed, 23 Dec 2026 15:48:47 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: David Virag <virag.david003@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v4 2/2] phy: exynos5-usbdrd: support Exynos7885 USB PHY
Message-ID: <ayueoyAUjCIiJjFq@debian>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
 <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>

On Thu, Dec 17, 2026 at 02:30:33AM +0100, David Virag wrote:
> The Exynos7885 SoC has an Exynos USB PHY that theoretically supports
> USB3 SuperSpeed, but all known devices using it only have USB2 and the
> vendor driver has USB3 function stubbed out, so we'll only support USB2.
> 
> Apart from this mysterious USB3 capability, it's the closest to Exynos850
> out of those supported. Unlike other SoCs though, this one doesn't set
> the reference clock by default, so we have to set it manually.
> For this, create a set_ref_clk_rate property in drvdata that can be set
> to a predefined value to set the clockrate to.
> 

Reword the commit message in imperative tone, please.

> Co-developed-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> Signed-off-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Tested-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
> Changes in v2:
>  - Use unsigned long for set_ref_clk_rate
>  - (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
>    error.
>  - Add Umer Uddin's Co-developed-by: tag for his improvement.
> 
> Changes in v3:
>  - Add Tested-by and Acked-by tags
> 
> Changes in v4:
>  - Rebase on, and fix compatibility with current linux-phy next tree,
>    and fix typo in commit message as suggested by Paul Menzel
>  - Add Tested-by tag
> ---
>  drivers/phy/samsung/phy-exynos5-usbdrd.c    | 27 +++++++++++++++++++++++++++
>  include/linux/soc/samsung/exynos-regs-pmu.h |  3 +++
>  2 files changed, 30 insertions(+)
> 
> diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
> index 8718e8f01e46..1b6c3e4cac0e 100644
> --- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
> +++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
> @@ -484,6 +484,7 @@ struct exynos5_usbdrd_phy_drvdata {
>  	int n_clks;
>  	const char * const *core_clk_names;
>  	int n_core_clks;
> +	unsigned long set_ref_clk_rate;

This should be reworded to 'ref_clk_rate'.

With these changes incorporated,

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
