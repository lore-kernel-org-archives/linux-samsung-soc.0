Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939066;
	b=0aLVT0BoUXzMIQaU2gTfqI32CLDjriA+jUe+s2/y9UHSz7jqcHzCRbGgJshYL2F+oIHx
	 TNcoUEouo7JEZh7RvnlyMxCiDQLHixaUhogRFdpauUmA/gvs6hLilZfQJPdhrQXZjXHka
	 +qt4Cm79Zo9sU34JQx7Y80oxHjL/TUITtqrwJa4g4iIwY6x5XswHMfbC9X8KaTNthmNi3
	 xDLAGNXza4xUfx9Z7pipS5E/T0vH0CeZSrs02IIQ94c/O1b0SmhSqtNuw92uUNRxLUKLi
	 CYKC9b0SQI8qgYMFPClqym0AgZFqECkWXZrkPtmI+z9BbhXwqE0NoLRlJ9LC76eOp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939066;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SsT8sLY1w7yQnqPguyFShodKwU3eS//8CUmtoiy8uRs=;
	b=Sfpm5564skOEWIF0INGiRi35YsKH9MzazAjCAdCCz0WA6c37UsqCbaw4tHo8tM8BkcPb
	 hZMC+7qBxvVEc1On8GK1ZxfmNudN9VYqd+ktSsd2+cfi+AkyQj0dsejNcT12tspWS2XlJ
	 PitOaa6tjllJjimnnD90EgsH7KHwbcGyrfn5BQfDshqjtk4fhSQZduBeoYifmxIh1diVQ
	 lBo4zHymwvElCF/jLg94XRxfALuDLOCljyNgYz/H7i79MZeS1IheLniVgElX7LzztdGS8
	 ibvx1h2LHyPXDLkkaIBWdVcFg/Z9eCg/b7q5QV5JG5ZCENoSwV2p4uPPO/b95jXxpsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9ySLDs1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAD3606A31A;
	Tue, 22 Dec 2026 11:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9ySLDs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A824B1F000D9;
	Tue, 22 Dec 2026 11:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939066;
	bh=SsT8sLY1w7yQnqPguyFShodKwU3eS//8CUmtoiy8uRs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P9ySLDs12syAyVq9g2K0rf6n/R1cdoF3N62threQ2DPScLQV/OwBQcR2wWZZv0/O3
	 R1JLBvI7GnGSb7CQrilkqRnRdltZUD9bqMhRwL/ho+ok7DfZBvZ6ZM1wja4CU+7iRA
	 mCPyXJUkKm8c3+4nAp8XBEy14Q3S9Auumx9JkMebNwKEH1WmJWQA3GxSfEO0kYYi4q
	 nw4nUGCe3G0fdbaUpFXgxZmBr7DtYuoFiW/dQjD3DBqqtn7KCmD2Zyx74G0vXuqaO9
	 wlTvOaZsyFeBXgj9G7B2UZdAm+1rGxR3OU7Yd+O4COx4P16p9oFHfCT2HfFveEEpOe
	 LRxL9RYIBrNGg==
Date: Tue, 22 Dec 2026 12:31:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
	krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe
 Exynos7420
Message-ID: <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com>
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
In-Reply-To: <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com>

On Sun, Dec 20, 2026 at 09:05:25AM +0000, Jiang Tianyou wrote:
> Exynos7420 has a single LPASS TOP resource. Use the audio DMA and SRAM
> bus clocks during reset. Keep the two register ranges and the sfr0_ctrl
> clock required on Exynos5433. Child devices describe their own
> registers.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  .../bindings/mfd/samsung,exynos5433-lpass.yaml     | 58 +++++++++++++++++++---
>  1 file changed, 50 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
> index f154103..264391e 100644
> --- a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
> +++ b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
> @@ -14,3 +14,5 @@ properties:
>    compatible:
> -    const: samsung,exynos5433-lpass
> +    enum:
> +      - samsung,exynos5433-lpass
> +      - samsung,exynos7420-lpass
>  
> @@ -20,7 +22,8 @@ properties:
>    clocks:
> -    maxItems: 1
> +    minItems: 1
> +    maxItems: 2
>  
>    clock-names:
> -    items:
> -      - const: sfr0_ctrl
> +    minItems: 1
> +    maxItems: 2
>  
> @@ -32,3 +35,3 @@ properties:
>    reg:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 2
> @@ -57,2 +60,30 @@ required:
>  
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: samsung,exynos5433-lpass
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          items:
> +            - const: sfr0_ctrl
> +    else:
> +      properties:
> +        reg:
> +          maxItems: 1
> +        clocks:
> +          items:

You miss PCLK (sfr0_ctrl)


> +            - description: Audio DMA controller bus clock

And DMAC looks like you merged DMA controller here.

> +            - description: Audio SRAM controller bus clock
> +        clock-names:
> +          items:
> +            - const: dmac
> +            - const: sramc
> +
>  additionalProperties: false
> @@ -67,2 +98,3 @@ examples:
>          reg = <0x11400000 0x100>, <0x11500000 0x08>;
> +        ranges;
>          clocks = <&cmu_aud CLK_PCLK_SFR0_CTRL>;
> @@ -72,3 +104,2 @@ examples:
>          #size-cells = <1>;
> -        ranges;
>  
> @@ -99,4 +130,4 @@ examples:
>              #clock-cells = <1>;
> -            pinctrl-names = "default";
>              pinctrl-0 = <&i2s0_bus>;
> +            pinctrl-names = "default";
>              power-domains = <&pd_aud>;
> @@ -112,4 +143,4 @@ examples:
>              clock-names = "uart", "clk_uart_baud0";
> -            pinctrl-names = "default";
>              pinctrl-0 = <&uart_aud_bus>;
> +            pinctrl-names = "default";
>              power-domains = <&pd_aud>;
> @@ -117 +148,12 @@ examples:
>      };
> +
> +  - |
> +    audio-subsystem@11400000 {
> +        compatible = "samsung,exynos7420-lpass";
> +        reg = <0x11400000 0x100>;
> +        ranges;
> +        clocks = <&dmac_clk>, <&sramc_clk>;
> +        clock-names = "dmac", "sramc";
> +        #address-cells = <1>;
> +        #size-cells = <1>;

Quite incomplete.

Best regards,
Krzysztof

