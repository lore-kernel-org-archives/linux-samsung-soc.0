Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790521;
	b=XHbO2NS4WtuMKNC4pDeFzNngmZhNCm/Tq7bNxv/lC/6rl1eMC3+gDMFwqeeBRGTP9ED/
	 qDURKiBvSLRH8LSC7NkZ/hmv1E6dD04SGuF2UTCuA7RPbV1HjVVm7NAHDm+0VmZXqgJuc
	 JM4ug09LnwwUlQShI/EkNgQrkyRNroKOsnpn8mvEuDgHvMwvIW3Jw+dXR3jgnrIYxStCY
	 qZeUM33A+N0PXiMYvawg6IBRyFpHRy8uKVl9cvf0Dx3NBTL5gPNkkaqtnEXrt4ToCxAYq
	 dwmIPzl0noFhJAe2psZgpKjkOJpHx8B0lYkWmGPTEbBoamtz1/55lTTjFQZpeJi1lRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790521;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=2/pbFvc3AyIJ048bD5zlPO5wDjmeruifgmIMVwhQ25Y=;
	b=hgOLvuaq4nE01s2E/KA6Kl/6aPeJZAZckpwG1JD4B9vSc6/DNISTn34jJmFJPfNy2eOD
	 TbrVUDURFmEC0zKKaug9PKfCgCKj/18bd4dsHtbIDysMR38hyhxbKu9MKRvq0EhtwEkkZ
	 D7pKeXllkXctJCFn/vD2C5ULK4FNhXTO/sHoU9ZtmLwGw2fMt4C8X/tb51fGWXecBOoaW
	 41VaqUxA9oZDHc3t/0iSECx/NpLn/miTkMOSeoJDjaoPL2TQTmaaO+1ZI0Rugub4/d28u
	 FHNdP6+i2/mJIPDLRvKNujzqFFNhwGyuPJ9/qNVGazNAPKQJJUYDkblpLA+GJRou/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1h+imrM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7550606A31A;
	Sun, 20 Dec 2026 18:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1h+imrM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9858A1F000D9;
	Sun, 20 Dec 2026 18:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790521;
	bh=2/pbFvc3AyIJ048bD5zlPO5wDjmeruifgmIMVwhQ25Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=I1h+imrMemLkdlqegR/4aXk77qxxbkbtMX3d6BgM4ZMRfnfTAEVn+9GsxMT2T3+ta
	 J8Fbpz7JU0m924Y2+gVWPzRY3mLEKFChhPHPdWOSZhqivBfcwr2q6NE0scvvqa8yPF
	 Hchzn1CfJvuI4CMPV6haw+/HUGwrARPddx8WOjey/7FoZ/MZrQ0H+I8ufXQxDUHrfJ
	 lzRGDPPlSj8PVCGSZASmHQKM1jExZg9sF71mxLIT1d0BFtfhH1E51LZCu1N0m+wjs/
	 sPAZgaACAHSxJRiVAIL5aDzFb4wtDRIzv7nyVmwFTeDq5PK43x9+flyPTSwuprS/pR
	 IdfGItzIxrhXQ==
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/4] phy: samsung-usb2: Add Exynos7420 HSIC PHY and
 FSYS0 clocks
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org, 
 bmasney+clk@redhat.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 vkoul@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, 
 cw00.choi@samsung.com, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, 
 m.szyprowski@samsung.com, devicetree@vger.kernel.org, 
 alim.akhtar@samsung.com, mani@kernel.org, neil.armstrong@linaro.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
Date: Sun, 20 Dec 2026 19:15:17 +0100
Message-Id: <179779051779.8324.9609348771893063534.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-20 14:54 +0000, Jiang Tianyou wrote:
> The internal modem connects to the USB host via HSIC. The first pair
> of patches supplies the FSYS0 clocks. The second pair describes the
> nine PHY inputs and adds the Exynos7420 power sequence.
> 
> Samsung universal7420 lists the bus and bridge clocks on both the
> host and PHY nodes in arch/arm64/boot/dts/exynos7420.dtsi. The PHY
> also programs the EHCI interface during power-up. Keep the clocks
> available throughout this sequence. The Exynos7420 CAL path releases
> host reset before setting up HSIC without a separate reset pulse.
> The legacy Exynos5250 path uses a different sequence.
> 
> Changes in v2
> - Preserve FSYS0_NR_CLK and size the provider from the last ID.
> - Rename the two 60 MHz inputs to free and hsic_phy.
> - Select a separate Exynos7420 object and explain the reset sequence
>   and shared clock requirements. No reset timing or gate changes.
> - Link to v1: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com
> 
> OpenAI Codex (GPT-6) assisted with review, code, commit messages and
> local validation. These revisions have not been tested on hardware.
>

Please do not combine independent patches into one patchset. Patchset
should be organized pre subsystem. If there is going to be v3, please
split clock from phy.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
