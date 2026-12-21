Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862639;
	b=cxkZtwNblK/D8rqMqPCF3DCcoSi1YBGeUpX7S3ksFzGUVK4UQLUNwh9BdFtM4hFBi+PE
	 oCJ9N2kaCtSa9KCxiC4rbwrn4jsC3VDx3L378TmtvcWg8W8WNv45VtWYM9oNl/CKdEJT3
	 Bj+3nBezBCBUQID53sHZId+SolmYQZTr4/cTt4rGr6d26n0PiRZO5r0H/zuhx8uBkijyW
	 OOz8SigTT3Uz8r0baPx8TH3V9za3YpuSjC1z4FPpUmyV/4LqA/a6QZBmrGm1+KZaFP4x3
	 N3XqpPzUnwSHHN4yHgedDkp/0YDA8lswlhS+yf8U9ZO19q0IbehYRyen1p7j/fPDVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862639;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qzEaAeNP90gDiBw3eqKOY3VS6/N5ti0a+aEihHwso5E=;
	b=P6SoGzFX67g0dE/XmO1LvXt+Z5MlCXl5eU2gBPDNQtPa4ZbdQL5LoLHOo/3riXkGunac
	 TGmbi8cRURibl56K2Qhr5+rD8FaAzvZ4/GII0M3Ynn/tpjcEav3m5UiVBJBsQ2FJJYIj5
	 nonGMaZgZE8410ZFVRgNvH7+1EwuFXzjUY3GCfFfaF8+rDMqz4y6p+PP2NJdGNKYTG1Rl
	 6M3dvt21MgEXk+V028duUgJ99Qgew7rbxUfmSpUMb2xxBATbQEp2X4U73FzVDKvMJjhkD
	 RxER2HTilDGV2+pHQM8ztiS5mc/kBgDmLwiOeP0ymKjZxRJDpbOWaXtr3uUuxU8TQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DofCheab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADEB606A31A;
	Mon, 21 Dec 2026 14:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DofCheab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9721F000D9;
	Mon, 21 Dec 2026 14:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862639;
	bh=qzEaAeNP90gDiBw3eqKOY3VS6/N5ti0a+aEihHwso5E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DofCheabCJMcs1sYGALOAgJBBYQ1/4aELtoV2vGkZlFjpHEtjTU7ClfvwihbTTcH6
	 HdVHpyuuM7hbY3/2DfqJQFVFnW42DG6JY4qt93In+h9RjBfdlWEORoCCzjEGWBsN/u
	 PUlRJ6+Qf54sSukGJOd+9V77iow7wpgvXQTvstsnCefAR8W8eDqjTjRRf1wRYoelWr
	 DB4fdKC6CKoyHLENtEtAW0TuM5w2Zsq39ODGokOIAMueed+coPR57OtLuZtl3DKV1q
	 UxJtyx8mtGo1fiPJtosJCv0zmXeDSUarVcdLyPO1xb+Rb7pHhifQMpn1S2xxsHlOAn
	 wS570/UVUuQIA==
Message-ID: <6a90eec3-356e-4486-ae51-807f0a2dcdc3@kernel.org>
Date: Mon, 21 Dec 2026 15:17:13 +0100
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
Subject: Re: [PATCH v4 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: jiangtianyou189@gmail.com, robh@kernel.org, s.nawrocki@samsung.com,
 krzk+dt@kernel.org, vkoul@kernel.org, conor+dt@kernel.org,
 peter.griffin@linaro.org
Cc: linux-kernel@vger.kernel.org, alim.akhtar@samsung.com,
 m.szyprowski@samsung.com, mani@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 neil.armstrong@linaro.org
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v4-1-322e6107aad7@gmail.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-1-322e6107aad7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/2026 14:27, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
> 
> Exynos7420 exposes a single host HSIC PHY at index zero. Describe the
> reference and bus clocks, three bridge clocks and four functional
> clocks. Isolation uses a PMU bit and there is no mode switch. Keep the
> two-clock interface on older SoCs. The internal HSIC link has no VBUS.
> 
> Samsung's exynos7420.dtsi lists the AHB, AHB-to-AXI and AXI upsizer
> gates on both the host and the PHY. The PHY sequence also accesses
> the EHCI interface before the host can use the link. Keep the bus
> path available throughout PHY power-up and power-down.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 53 +++++++++++++++++++++-
>  1 file changed, 51 insertions(+), 2 deletions(-)
> 

Four versions within two or three days. It seems we need to stop
reviewing and give you time.

I also think my comments were not really addressed nor responded to.

Best regards,
Krzysztof
