Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840903;
	b=BOIygscCfuh1OiFyVnAJcVRYOZVncePX9YXYdWnbN3EFkP0rnJZHVbzAzL6YRWSDK67K
	 X9VugxOQtqMbxDn4ydI+y/eK+Qh3EXj4D5ivHB4fxU78+Qi1zAHCnjMJHrsMIaVztByjn
	 r5lnF79yRThbkPArE8Q5tHGzBk3AuG4rV4DBGXEI6QgTPUoJhU7UI+glRua+Zk1bhIOSL
	 XnwdJvhFC82/leg5jrylagE3TWIXf6KES3D+oewlARu3XPusLosZ05GmKWsBmSg0SDpdq
	 tgFScEQmfstJPebGwDhjAPZGn/nBhNClr86pu2VHgwHWDUmuB+rT8GdqEMjNXl7VodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840903;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=el5Edifv6vMmz94P2pgXMZyZQy/t0GX6ZqjrjbsN1ag=;
	b=1231wphZVsrsRqmPHOxSpCxY5Ow8zvYaPxLEJfk/DG7jsMbPPNgCMz12uWAPIQQtzs8t
	 IER/3hgl46MvX0NmSS/dLScrDvG+tBEHGLtscJOi0WlTxZHB2v5LpCCb6afStlE4SkNks
	 HSF3gzK6XI5RT1dP8qruEYK4b7HsqUQXnMCsrtEeUDvbn9gpfZBB9WIo6IXLhTyubbJ8z
	 EQiYLFdjYo8Y42GH5zEyWdS7frWjCf/DEO3buQz91KU01+mwEFFubXNJy5QjQbHvZaoT8
	 vF9Ihuo4F/0FyNBPPl641OeCV/EEoiTQ5zQN61tVN3+CKGrOGULp59GHufVf4yluygA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LRt/P1Px";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3DE606A31A;
	Mon, 21 Dec 2026 08:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRt/P1Px
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4070B1F000D9;
	Mon, 21 Dec 2026 08:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840902;
	bh=el5Edifv6vMmz94P2pgXMZyZQy/t0GX6ZqjrjbsN1ag=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LRt/P1PxcGKgAMzyWHKSusyrOJkT2oo349qgAT0ZCxn0+1ZdkvS+5EK2J7uEO6Myp
	 JBpfO1GFUuyaepKzQFAqW0ncO56N5dCXfNZxKySErlq7+NxiUdLJbXsZRBaSrR6+JL
	 GWZr2bVIyy2Xg7Sflzh+j3UyaF6MYylp7ObccQgVOlGTwkO4VsRi/FQZ4SROQcsGLR
	 hKZzbQO4lrMbNSJ7rlCnuA79JbtT3KBi9Lsfx+sTqSvU4YER3WQWySTwtvgWK/csZX
	 uX7TerPqR1Y+TTYwocqizhS3S3mhrsXQr4RdH/XQAQZmNqmiw3qOFGG02jy7JG22fA
	 bcDAfbbLJe4xA==
Date: Mon, 21 Dec 2026 09:15:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, devicetree@vger.kernel.org, 
	neil.armstrong@linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
Message-ID: <20261221-educational-stirring-meerkat-a06aea@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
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
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>

On Mon, Dec 21, 2026 at 12:35:11AM +0000, Jiang Tianyou wrote:
> Exynos7420 exposes a single host HSIC PHY at index zero. Describe the
> reference and bus clocks, three bridge clocks and four functional
> clocks. Isolation uses a PMU bit and there is no mode switch. Keep the
> two-clock interface on older SoCs. The internal HSIC link has no VBUS.
> 
> The Samsung Exynos7420 device tree lists these bus clocks on both the

Does it? Where?

> host and PHY. Keep the bridge and 48 MHz host clocks available for the
> whole PHY power sequence, which also programs the host interface.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 53 +++++++++++++++++++++-
>  1 file changed, 51 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> index 7db7605..0caf417 100644
> --- a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> @@ -20,6 +20,7 @@ description: |
>      2 - HSIC0 ("hsic0"),
>      3 - HSIC1 ("hsic1"),
>    Exynos3250 has only USB device phy available as phy 0.
> +  Exynos7420 has only the HSIC PHY available as phy 0.
>  
>    Exynos4210 and Exynos4212 use mode switching and require that mode switch
>    register is supplied.
> @@ -32,17 +33,34 @@ properties:
>        - samsung,exynos4x12-usb2-phy
>        - samsung,exynos5250-usb2-phy
>        - samsung,exynos5420-usb2-phy
> +      - samsung,exynos7420-usb2-phy
>        - samsung,s5pv210-usb2-phy
>  
>    clocks:
> +    minItems: 2
>      items:
> -      - description: PHY module gate clock.
> -      - description: Reference rate clock of PHY module.
> +      - description: PHY module gate clock
> +      - description: PHY reference clock (12 MHz on Exynos7420)

Drop "(12 MHz on Exynos7420)"

> +      - description: USB high speed AHB bus clock
> +      - description: USB high speed AHB to AXI bridge clock
> +      - description: USB high speed AXI upsizer clock

I have doubts these clocks really are inputs to this device.

> +      - description: HSIC PLL output gate at 480 MHz
> +      - description: USB host clock at 48 MHz
> +      - description: HSIC free-running clock at 60 MHz

Best regards,
Krzysztof

