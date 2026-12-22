Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955801;
	b=XeYP6WDSJq2IH7+7fXyGCFiQKoNHtgA9rqU4HPkk9fChD8JjiPr6NXGiT2VFIILZ/Xjl
	 IqnBsxo4Ag/xbJGE1PeqhXAZwuqr0HMDovYDhzvNIsmnTbjkrzYwHfmf1mVYL2KLRHTEk
	 3Kq79LywvPTCs5LuWZolvC8WRrsRWq1+fonIs044EPHCwBdVkgcy4JX+cqC1lBs4YlHun
	 Ns6T1GMrqpi9kYIKpDnKDeb9cDz0bjY6hDsQ5L1Ti+3MHwBjUURRXeP2R1m5VR8ZCbYwm
	 TFFHMr0VyPaGCaJovses3sJ7hdjw1Ye5b1ju6Inpa6K/iC0u6B/kTZlbKc1ME4ZOYNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
	b=VZ9+Z0Rt0xruiouBnZaTo0WfyQnq8TXlMZXc9U8Yw1ANq2hPRVuNyxDCFaredMSpG6lR
	 azyMWGM/NENlzK6cV2lm4dWq221Ku+vP1kBUjhD1fTeETqGgUewed5L0dP14zwUd+djEd
	 Oq7TZndPLAr4CNF+dNm+8NXkjz6Z6BXyeqdzd8Vm4lGEbWG47eKRYClSVz9UithYYo4Ko
	 nv5OOVGv7D8iv0oYI0h54sP1Jo/5poe+9cTLwpEL1m/VmFRSVprAKEJijtINXFOC3nIGc
	 h4Ai9J3PQZlDeWYYQaVep94jRUhVbaelG0L9IbwkHCBPGgkoKNDYkbVNs68nVIAYTTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH4u9lK/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B130606EF34
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B130606EF34
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH4u9lK/
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so395545a34.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955800; cv=none;
        d=google.com; s=arc-20260327;
        b=QmRVU8R5jdI6TcXYOxk3rRSjvdDsSEJkJqK4nvVSuN2ePnz1WAxyl0uD0MrGvfTPoQ
         MfGDmRd7YrLL5yDebU02G1MXAG7VAU4t2fx8lKBfCqrpWbyRx5f8FFbsYaPY8YpkWjWT
         mi7tS9YLw3023aQm2BdjUn0zPjOm8DTBjQajcEeEYop+BeANDgEIFUsgk0rudUQhHUFz
         Zy43tv4phpYGa1ugXScWeg1F3yABtuj3J5f5SjBBo0lMi3zu+6xdSvtDrhPno1d+v0k7
         VkZMjvwW/VJE1oxkqFV4gNqgVkU7ktEchzwfZjyFigvUMu+Cy5Majn9aUhpyvTWLF8KW
         w71Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        fh=+ew3hjhmRNGGh9GotSkHQRZUxtfMZG3d1pPrIvUb6tU=;
        b=s60XbAoD6AN7bsgpIQHZ89powDbALQVKlYJcWeQShSPlF3j771jmBiKEcn4rIGKSDc
         vD5Az6soAZ7bZpuNEFrBGbF5SJ59ncAcH1c0yHcI+fbC3+zLsyCwC+3zzCaxEib8ulYT
         ogy/dqyDfMLN05gtgTsSv+Z3lQVaXp6fcE8rPkiSzmFpSlMC+LwoVp+CBNeGQu4d0bD6
         VA3tg6RYEyz719pFocMfcwojLuXmFsIjnnvrRlv8azA8rnWjsNiW3LYsbTT9H3lbh4xO
         Cn+m7+zYGSW4y8bAp7ASyWCAgtv9Mphj+FHlL9eybhT9xu1/W+xsNW6yBKIaEYG3GlJj
         mb0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955800; x=1798560600; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=OH4u9lK/22wdrgBv0Uoo5hjvQKM9aWPXGnsbfNeeQZvLGGA/udsI1OZz++7Q9wyf8P
         66dbbVWWC2RlEa85Y2tG9WKxvkuHW17jKuXC3HZrZjce6QPt2tGJFW3Nr3qfhED9oTdY
         QHEPcjop9dJpXtjAP3qhy932yWQZaJHwV1rNW6N7LDejwnC5ivsUWmx174z2I9T5QhES
         1M4y0wYmmHDLmymRxapbkJootX7Uw/cterDZ1bXG+wrx/HRB/zfKJbI+VhB+BElk9xso
         D3QqHLdNT5BWiKyyGk2LC4DTP78dZDqRf2Rulg0vf3BFy9VKG4QbQaaIWuQmPjRhp6Gq
         nf/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955800; x=1798560600;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=AwmWO7O78lNrsOIXxoE+INJiOgaKhZSvVI2DlHAAneyZDAHDBAFxlo0xp1m/sEitaG
         sl/lIXRI8NFQRF2TsYUk1jN6kKqQ9W3B+Fg1SDoHDyioDzdeTM1qX1wVqRfLt6zh7fbq
         RGKzdBc5tmo/vQpzD+OafxFsHyMnECh9MV0L1VPPgp69B88f3Avio3IKHYgYKJdN36ui
         rRtsaR3d4NbzU1F9mk0Kprc2bZbx8CX452gVhvQAbxEIel4RNsijDPDNF0amJs5gBp1E
         NZjjtFIRr0PwXObYCOWUm3I4ULtXLN9oUghWjSC+A+oeY6RJop+hZw6Qw/33eef75jMB
         fTiw==
X-Forwarded-Encrypted: i=1; AL+hErGNTGzockkm0GqTvH5phuKTp4Mfax4n/qP9PsnOkSjddky7k5n/9NODZluenZ5j/IE/K8rkndU45Fz9jafmaEbQUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDNjSzQbwLBOcPiyqAoW/2KfgH/+jQVMEB9NQZ6BKnA4y4lIsp
	yGkN81WCHevzAqHTqbIMODFHTORXh7tyUKipO45V/TEMMBenviawQuoOvxkPX5ielcPLwcfa7hA
	R6hYOkIp/LdHq1UMxCv5zqu1e1si56sw=
X-Gm-Gg: AZFdTZeAaeUGlLfKJd26sF8dnH4j/nzrPTGDzaMtvtS3egoWU9jZcN+fBWi1/IbhJ00
	xFhh//lLSBHF0g55XKlnw65h7e/khsezLTcUBBxe1R+alT1M8nlgou9Lybymm4jyGzOixUOKk9y
	XnRWHxjvBs9HZdzMSoFhL94LaGa9ggKhspFaQ8o+Imzw58Xze3q4taFxUCB1Wj9IFf48PV/Xlo9
	cF9WNipky38V00+3GIZ97zYV2vG6EzWq50ChsYpTHNYwfWqTJYqrgNXMrgdpxPJrorihC9et7SB
	YT3/pg0cSQiucmF5MdSuTrM7SWAcrdL3K4Q58SnrS6FTMmAauJBIa5+pfKOpoo2GOdWv8++x0e5
	Gy+B61WA7I0Aj/kBlf5445pkp/Q2oj0ulCHMSt2Bl5Nh6EOD20MAzbIJ2PA==
X-Received: by 2002:a05:6820:c0cc:10b0:733:37b6:8d01 with SMTP id
 006d021491bc7-73ac68683c1mr1402492eaf.66.1797955800408; Tue, 22 Dec 2026
 08:10:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:00 -0800
In-Reply-To: <20261221-educational-stirring-meerkat-a06aea@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com> <20261221-educational-stirring-meerkat-a06aea@quoll>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:00 -0800
X-Gm-Features: Aa3M54qVRkNcrMZ2_BqEtiU9VVUPSJ9pdHu7cbdOPTAl6Iv7RquY-EqL4WGoxmM
Message-ID: <CANiBRxcXOGJFZf8=NEG+PE0jk+2OKfND=h=0ogYN5iw9-coPHg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> Does it? Where?

I meant the downstream exynos7420.dtsi [1]. The EHCI, OHCI and USB2
PHY nodes all list gates 5020 through 5028. I should have cited the
file directly in reply to your question.

> Drop "(12 MHz on Exynos7420)"

I removed that parenthesis in v4.

> I have doubts these clocks really are inputs to this device.

I can't establish that from the downstream list. I also overstated
what the power sequence does. HOSTEHCICTRL is at offset 0x30 in the
PHY register window. Accessing it doesn't show that the PHY needs
the host controller's AHB, AHB-to-AXI or AXI upsizer clocks.

The upstream EHCI and OHCI drivers enable usbhost before powering
on the PHY and power off the PHY before gating usbhost on suspend.
That ordering is relevant to the 48 MHz host clock too. In my held
local draft I fixed the misleading <&host_aclk> example phandle to
<&phy_aclk>, and I'm holding the binding while checking actual
hardware clock-gating dependencies on the board (there is no public
Exynos7420 TRM). Once I have that evidence, would moving ahb,
ahb2axi, axius and usbhost onto the EHCI/OHCI bindings and drivers
be the direction you prefer before freezing any PHY ABI?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L1127-L1155

Best regards,
Jiang Tianyou
