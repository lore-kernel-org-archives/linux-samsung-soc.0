Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798516012;
	b=Zy447BmpQsqEN0GYOmtg3WEx5kGkMqbTJ0TqXUtekAxLwTuGmI43zXNuITOetUp2Dxad
	 Y6IfcGJlQBw/qvqD5CmPyE0N/3DjGpZLIhHwXT6z/kpeAaQ40NAOx7R+IBgW6GMZ8Rsnr
	 8BgWxmeCvA+DflNjQ2SyD//umdpqzuKf79IAim20oq0Iycgbh7u6Gmwx4qGcCbFkvR//b
	 ZfbxYqrCG40VIuTj9B1ZjDeOH3+EtGSO6fc6sEMLLZfIuHabXCBIA04J8hLDNnOoUC2ka
	 SwLZxIDmBulimWHbqNN+xI5ngLfpyYPBP4wpUowppILl2qUBAREk79ds+GAsA3zuGfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
	b=Wjghcyidu/Jy0kFIk8r3szQm5Y01ETRjDR6prxZJ8UAb/LFFD9Xx419NlGpun2j2onH4
	 2PNp38AltJ4Zl0arGAvJWPAM7Zx9PWpODBjdHKSIllrrEvHe1mRFCRfKMVPtuLC1hwvMD
	 WHkxl6Osu/hNVu9FzqYxXiWaaCMdk8nlMyrygmb9ilXqNChPu4uPJ5oIUcvVf9Y6hIuh3
	 kErFsUSxoZK+4M2vcCvco3o+njbOWgvCaut4fk9uQJX4/TCQpJC4BB3ksEiM9mInsQJLo
	 6QcdlHKhVZR/zXXZlCluTjevqMijxAafT/fu8Zb+a+05danBPtTusJtqKidHMYktSuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjo0qO2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD8F606A335
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 03:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD8F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjo0qO2T
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-71e107c5b58so1903487eaf.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 19:46:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798516010; cv=none;
        d=google.com; s=arc-20260327;
        b=NebZWi07rr/WQ/H0gQAy8cc7gzzGL/X2luGs9H/IXE9hs5as+MmF/zY+GdCclfSwoT
         7cJcj2mKo7T0ckN8WaE7Xdx3TYm9Cao3YB6T1BSEVQJ9OHkkSaTRyzUziGPxUVYnaesR
         HfZUZVnB0krxHaTZHb4E/3RLsKHdHlJUHvrvigGsrPe2/S3yrCQXfUjBGfrdCNEjfEBM
         P2Mja4dOH5A/acW69/b80zOT3bNC6S6IMArz0/QrXxeiiez5NjSwLWI4LkSLSNueQAKr
         YWUTYCzW9oavnabC6Xj+tcBBuU/sYHGiYNcwPCCaiwQlTBTEfUrhYhJolkIXjDNaHNBi
         2wgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        fh=dBnmvGVvP3kCl7BBW65VVnuUpoqxyrr0wYYuUBQSuAs=;
        b=lbSRJrV7zTks/9/rUlcCJeq5MlK/uSCDuVp8eurhEWdF6C0y2XViQ6GQi/erdANDpv
         +zO4WRaJb1Z1sjQ7QJu0QmwXY+9HDFeiyN4f92Z1mTygytORvES+Ek1AGOqjbAOdcSE+
         vjkcMJnu2GwGNe1G5TlJX1bxnLSgYBAdoyS+UrixJiKi3jUcR9V6cezhCM2mH1Up/zQi
         XSSS+1hwmzb0ZwZRUBQ4K+PT5tcI0QkmRcnCl9r+JpbvxAfSuWqobum84veccnqLAjJ5
         CWO+y32jyEvvxZ7Ob82781xwVHWHcyOeqx2vIigMlJYrhi51VJT/CTn+1ZbpwltuHrmG
         t+Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516010; x=1799120810; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=Pjo0qO2T9gtdH00cUFW/lZ+hMsx/PZtUO8ufJDpGQ3XJ8ou2oy6d50PzI0/nTDF8Kx
         QtKew6VMByfaOsSiMABDZ0FUsbajB6+fo4pU6Dm43cX7/zRKoj0A5UXokKWBl7VP1Sg2
         Jc+9W2/ndH7UChzAdJyvQz16hTs/fNV2VAa4l7KAP6/9Vz1X/PmLqlBPSRvnudWHLAfj
         7HnuYS3alPa7uzCIZ8yXjVv3z6Cqu4BlNv9VRBJuG7JdP9XCmxG1X3v7Ntdw8ZOly9f0
         E7gMr9pNNOvLtSY1l/gyZPDDmNk/uHYpA73W3QlXhUeTLF0qeD+Jh2951cw6pArxG1XP
         GA6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516010; x=1799120810;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=YNqAT2wIs2kXyO5Gna69ORww2mK0g9o/9CBKpQy0zj250r6aW3ILNxm7Swx/UYfWmQ
         W1j+QpfQEPtsIi5ZeNzrYFrVnWKL5fQdcy7MgifJnvqHtM95uddGCJvlMo1WGgWS1iPB
         oO55pwdEcAqye2ggEY/PThF813+YRMR5ln2RmLF6K3QYhGMN7mw/8kGn+I6JSlpwIZdt
         UMrWu+h0dAQGlHSKmgQ4DqygN645hKgCOVmXep6yIYOncPiFgvSDO/CP9/RTtA4qWPXd
         /W95Qm8H9ki0f3oatOwxxQvC/KekMgiFukrESK4jB6EIfRMkfa7teAPvzg6cPDM52Ept
         IKHA==
X-Forwarded-Encrypted: i=1; AL+hErF/+etY5PG75K5d8PiphH5PDb7akJVcXbDgvnJlyXQv16rp8KhyOC3j2ATaln6IFnE+fco+Zo1ELrVQE5CtLhW+7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCCKmi8CZQBH7L8xuCHpRUNP5I3gLnctUpzwHcXOdYNvXVn5MT
	i9HTv0wu+UGZE+kQJmzJfUk5v1HQw6gmkSGR0L8SucncpeNoaFJQUHu5koWD1ddBSjG5GEfrvEq
	pDAlg25GocVm8LSHPIAgTiS+692r4Rt4=
X-Gm-Gg: AZFdTZdXrlLM4Yr5ia880krxvfkiVpdTfq3Qz4Vc6w6UFjAh9UWYiUKwBRtGaY16Dg6
	haLdBaBoej6uprErFQkkL8xIeWSvgXRdxmbgQ8O/ZCdYZ7L/grsjrLYNsX9oLNSwVZE/OR11IWG
	tMnU+8d3ocPg7ZojsVB+3OG+dZynPrBIAHLy3hNyby6MU0nymF/rsE6gDT1vCnnGc1jEkh6odTk
	e1S37Ds5354M0ezJ/dcrarwND0xvCPFDcfKgqaNdh/2SfoqLcHSYnQKaU9r/M/gtt3uVhJ6qfIN
	bDiAIZiJw/omEpfcFc3lE03gFMQwG/Vcbcolmks0AUEoS3HsfoVVkymOXlF9T/mm6K8NairUm2n
	YdYmKdwpDn3WFm6Y+zrLZrHgdDBjNzsa+c8ziBT78EbmmC7zQKDj7bIJu
X-Received: by 2002:a05:6820:5711:10b0:715:21d1:b81 with SMTP id
 006d021491bc7-73ac85476c4mr11736938eaf.80.1798516010464; Mon, 28 Dec 2026
 19:46:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:46:47 -0500
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
 <20261228-deft-neon-cuscus-84ef8c@quoll> <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Mon, 28 Dec 2026 22:46:47 -0500
X-Gm-Features: Aa3M54pyi9Q_50Gf2upS_IHq7WU9EAKoXHWSIvWXOl_AtxVaxSvtcyvee9YrL6Y
Message-ID: <CANiBRxc_UueC=EJP=eQG9c34b_+93MeO8+PVKJJoAhVvjZDvfA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
To: krzk@kernel.org
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

Sorry about the confusing wording in my previous replies. I didn't
review some of the AI-assisted text carefully enough before sending
it.

I've gone back to the stock G9209 kernel and DTBs. You're right that
the missing gate in the downstream clock driver doesn't tell us
whether SFR0 has its own clock.

I could identify the DMAC and SRAMC gates, but not the SFR0 clock. I
also found that the downstream driver enables DMAC before all three
resets (MEM, I2S and DMA), not just the DMA reset as described in v2.

Does anyone have an Exynos7420 TRM or a CMU_AUD/LPASS clock diagram
they can share? In particular, I'd like to find out which clock feeds
SFR0 and whether the LPASS reset logic itself needs the DMAC clock or
only the PL330 does.

I'll hold off on v3 until I can clarify these points.

Thanks,
Jiang Tianyou

On Mon, 28 Dec 2026 08:40:35 +0100, Krzysztof Kozlowski <krzk@kernel.org> wrote:
> On 28/12/2026 08:36, Krzysztof Kozlowski wrote:
> > On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
> >> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
> >> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
> >> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
> >> without reading a version register) retains both the LPASS TOP
> >> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
> >> exynos7420.dtsi and sound/soc/samsung/lpass.c.
> >>
> >> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
> >
> > I do not see how you kept sfr0_ctrl untouched. Or what is this even
> > about. Your new device does not have sfr0_ctrl, so are you speaking
> > about existing device? But how could you even touch existing binding?
> >
> > Sorry, this does not go to the right direction and LLM gives you all the
> > time wrong hints.
> >
> >> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
> >> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
> >> 3320-3332 declares the enum entry without a gate). For Exynos7420,
> >
> > Drivers are irrelevant. You describe here hardware.
> >
> >> describe the sramc clock and the reset-only dmac clock (briefly
> >> enabled around the DMA software reset pulse so ADMA can clock-gate
> >> independently afterward) and provide a full example with power-domains
> >> and child nodes. The example uses literal clock IDs corresponding to
> >> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
> >> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
> >> validates standalone.
> >
> > I understand nothing from entire commit msg.
>
> And to be clear: whatever you claim here that Exynos7420 does not have
> SFR0 is not true. It has. Its address space is almost the same as
> Exynos5433, so SFR exists and it has the same or almost the same
> register layout as Exynos5433. Exynos7420 comes additionally with two
> watchdogs, sysreg and VIC.
>
> Best regards,
> Krzysztof
