Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841198;
	b=sFwCJx2UFQN+ICzc/NDC/1+0V4HkR037iXu/xJnBR5zJy8rS6Kmb71b6+9APOmdJ/Yr9
	 PMI71VbqTTcwzg8XRYb1BIvIMVsD2SHSGhQzzzXazIGUPLooGh+o4bB4l3vSuUbSpUg9e
	 lOhaUCv6k7zIl35U4PwvkbaiDcvcNUdQCXv3ML0xCDsHRs/sFOuz3tYqtrUUG91UGpnz4
	 twvV+pWFMSpNiQ55kHa500lc3DPFAOfpL0+A1zYVM+V+XybYLfi34AkUL7Kpj0+xjxZsn
	 KNe5nX1BVGkoa7MRW0A8n6EUJhs1K5lUCjRpfaxR/4hFhwotoLX/3c9awmoJjsbIcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841198;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bb/3WObJwZ/Hh2kfO1hnTXdnU6y99eTG9rq9rTDsPCI=;
	b=pAgJd5cfAxUup8o0frBz+y57Fen4ZWhUbpil6he3Y5suHzpyGgZRknhQDenRBJ/G3ns5
	 ju1gKI6DmqdjgAvpCdsuSJzhksgUlwqYNhMm//CexZX8MSrrqEvPvvfjxDHw5hxnC5lxM
	 1+TW32V4GkuQeR5n999cLQN3Uaa6eYgeEDw+4iH92DZVO9OwmCnJNOmdSBmNgi3c95I8J
	 dHb8WbrxeHR4A59qF3hqFvKrKCltCWaCXCe3dAbw4Gxrct7i1bJxdb5gR18NkJF/9L7QX
	 vMAaKe28lYOaah3zkyklVofFDrhxeQO+lqydZQaiTtcLNXma+UOVTr0n8r9qH80GnxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Omjxj+51;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A73606A337;
	Mon, 21 Dec 2026 08:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Omjxj+51
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1209B1F000D9;
	Mon, 21 Dec 2026 08:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841197;
	bh=Bb/3WObJwZ/Hh2kfO1hnTXdnU6y99eTG9rq9rTDsPCI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Omjxj+51RWlaJpyL3dgQIh471lIu2cxZJ8Xj0FSj/Bwv7pM/6AyqbVbsLhwLyT+fI
	 2Wf+m3cAjSVhiLeQ2YQMFF2hoqNibH+vJs5kPOLYGYMBYxRalLl2eNFYB6N1DYhkm0
	 ZjxLmSh9yCDbMNhhk8Ob+l1lyqaVm4jVAqvW1XfBQWEFHKsFCmo+FMTB2e8wsrg+Xm
	 jAzlM7zitOC/Ff6/SasomoXiPJOys0bSEuQzVVCxcqsxwFzw4SIEi4V7zrTTAlnlCi
	 OLjYhmS+ebHtX1RLGPqrZRi9C+Zw33FjvULA1SZ0ddVBHqRUaSjMrRcFE0v4Yv4Kgb
	 cZaQW6Dkr20lg==
Date: Mon, 21 Dec 2026 09:19:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	cw00.choi@samsung.com, robh@kernel.org, s.nawrocki@samsung.com, sboyd@kernel.org, 
	conor+dt@kernel.org, peter.griffin@linaro.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add FSYS0 USB host
 and HSIC IDs
Message-ID: <20261221-neon-catfish-of-mathematics-9feec1@quoll>
References: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
 <20261221-clk-exynos7-fsys0-hsic-v3-3-6e9545fa24b4@gmail.com>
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
In-Reply-To: <20261221-clk-exynos7-fsys0-hsic-v3-3-6e9545fa24b4@gmail.com>

On Mon, Dec 21, 2026 at 12:35:08AM +0000, Jiang Tianyou wrote:
> Append the HSIC PLL, USB host and bridge gates, both PHY user clocks and
> the 48 MHz, 480 MHz and reference outputs. Keep the existing USB3 and
> MMC clock indices stable.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  include/dt-bindings/clock/exynos7-clk.h | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
> index fce33c7..1e61088 100644
> --- a/include/dt-bindings/clock/exynos7-clk.h
> +++ b/include/dt-bindings/clock/exynos7-clk.h
> @@ -138,6 +138,18 @@
>  #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
>  #define ACLK_PDMA0			9
>  #define ACLK_PDMA1			10
> +/* USB 2.0 host and HSIC */
> +#define FOUT_HSIC_PLL			11
> +#define ACLK_AHB_USBHS			12
> +#define ACLK_AHB2AXI_USBHS		13
> +#define ACLK_AXIUS_USBHS_FSYS0X		14
> +#define ACLK_USBHOST20			15
> +#define PHYCLK_USBHOST20_FREECLK_HSIC1_USER	16
> +#define PHYCLK_USBHOST20_PHYCLOCK_HSIC1_USER	17
> +#define SCLK_USBHOST20_48M		18
> +#define SCLK_USBHOST20_HSIC_480M	19
> +#define OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY	20
> +/* Legacy count retained for source compatibility. */

I'll fix this.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

