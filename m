Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955809;
	b=B51nylEdhnHQ0c9AEUqx0PZqiBYrF4cIVCNy3fQ1nYVmqR4aPMxJ3XFRmcd4+IKP0+rJ
	 xT71MlLyLR+kpy0JILiUZSoDsDovhzickm514Kk+jiZhYOlGDB3FZPQRrfucJgjhYGfSI
	 dnwMlB4zP1KaHARXG4sJpXoZm4IpdQISkpGVJfoTIULPdTiQkWnCWd0PhYPKFa9TC2LeT
	 cBfUKcp8e6Y6NRx8BHeNf0YfkaQkKBbPR4e7sGVlPkXOoLKQnnJnK+ws3s65hwlXx8+kp
	 xLSW+lUb3TbCurq7JkT6x39ZJnFALts3mjBLmLGfRJdwBc8AGv01DpF1TWZ9NxkGwHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
	b=lPAv/fXmVdaQo0lR0s06CQFPmgqyVm7U0w7QtqtVSa+TQisS81McCtcvFARu3G6G6Eit
	 ALTR325UzaH706MFnouIVtmejtd7Ju8Kqoses+jOUOHa3qXWstYT6aAIXonqYbvgqmRXJ
	 2PGmhmVeRNnmustnzIgaQq41yH+A2+OjtB/AH5rRZ0uXMf/Vl3zlBd5l/HcThr5SGFi6o
	 TlmfrK8Su/7TG5NmgmUPWTQCg715xuHLNv0pPgXdujLF5xySK43OZxHLs0bEX5sYRpd4L
	 iGPgHrSRn0ANE+nwk24wyIaw+aSeyAhyYHrppPbCs+ai3ZjC0RbPPwSv6T5NWz0Ajvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBTVG+y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D01B606E179
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D01B606E179
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBTVG+y
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-515f81158b5so373231fac.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:10:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955808; cv=none;
        d=google.com; s=arc-20260327;
        b=GCAriovPdzvKkJhZxSLfIAt1/hET4DYXEUk8PMvsyJ36RrZjMIG02CWK3ghlXGW7T/
         eSMLa2++5RMZJQlC4o0IUCwwDl7FU5WyRSjtoWcSPKWxdAiqD415eAQvYEMXNYyhBvF7
         Buj+Up1McDfjuOcAfkve8iNJhMxGOJoPpm2V4Am2OCGc9H7qGOhXYR/vC9EpO2h4poVc
         Hfdie0WFcip2R3GacuzpVvNtFtjtdm5n4aScYSfpk4ScNFjZnNrEAbaVDklKhWXzK8oq
         i3CrrzsroDU22xgNhHiFtOR+iy2J8AcpZ3cElvOK55TXB1PFml0mnntD+cgw39QuSyfl
         Z5qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        fh=CzeKvPUWqUKSULy9nb2cjiT4Z7eXrGJvhvztB5xqgG0=;
        b=WBS5/WZ7hoRSTH4OLueqJnq7hTFDIsIWEISoVYK5MAdLm6NN+6vRfpFR7ug0IVp0XR
         deHkdQ97ByjSUr2u2uiGrd/Hn14Hl+A75/2id5iDkVj3XMykrrOz2BbD36KTuBxCIbsT
         C+wi+UonyPehCsezWuMIPMxpllXVbbtO7CAgU7plM1KQiOaxRsr/g7na6fuQDe8/6Lbj
         i4hCixiXwmwhcTWeqtDp/kX/ZasR5I0/1ImfFmwUtvbIVWhFrgLp7LEWCHjLrj8En+uq
         tNsApvNGQzdXvAmSDe7xxMT9HGjA/Qr5UZdq6V6CQ+8kuE0giKiAtvhVGmKYnqizAwjF
         wttg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955808; x=1798560608; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=LiBTVG+yZAvowUkwOCoaMgCz54YW7Qoykv1NB31S2OE78Jlm0EpnobTjACUe8WTNat
         JrnzShKBOxIibapNQHK9QmTuZQDhacezdDi/9JEn0ZFE8Z53xlQA4M2t4hkriHFQTX7L
         cGNys+n+y4qr8EEYIrLBTm20vqEQbhHvFrc+gldXQI+zYucxt/WY6UiuZ+YF5QqmatmM
         QlflVbprMCZdQOc+tQe3+HAj2qDDrXEXXzN4MGPdCKr6rBnCwOKxjlUTbyosfLyX70Po
         /td0uAKNoZo/IcCPx5RDYcMQsTChn2lUmGf7G2sB+vBUUZLPafhprBJOS4ELWdg1kWZN
         nssA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955808; x=1798560608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=rWGCdPAvAmvROfJYVHHKSDJ8qTn/dbbIuwvmePAOn+Rbro5HcIWlB10J/Zlp31Pivo
         b+xEVkxJXmfU5H6Cj+S5mg4keiahD46ao3QrmOcAkXQ2hXUFZP5WwQZyIHEVtespIgz4
         ROhUVu2faKkOuwZIEbX7kKcqOy6/0O5jVbucy4dBiQYO/79bfP4cRFAIIXVLczPQ+/KG
         +dwE0iGR1k90ZDezWTqE403dn+vLr1Mo0lJmD27Sa4sIMedUEoq71JqPnqiO+dRyGCuS
         YR3RN54M40iPeHz71nlS25806Sw+2I10hy9x07VNV+vrpsXygzf0jxKpJM2OEpDdYyyj
         fzUA==
X-Forwarded-Encrypted: i=1; AL+hErFimCB+dxpvv+Cz3leZ/Iq3Eoiuz4RLNF9ni4lnf3NpP76ljK+EvxkQhB4lHiBsMGYX4UOAFFeF+GFsHWt2GhB6MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHNsNF6rtQL6RDsdiBg/n+eyktyVy8iTe7sQ3agSwHYEQrnY/M
	7XjesLYfmwL7aN9oVNhtnUtkpDJZg0YPLyOWLtfostleCSyu1YUL0xMDKuxdHOs6WKro4dVnrH3
	q6PZIhEfnbZDDtqQ7wkF34ndUI+juxPo=
X-Gm-Gg: AZFdTZdHFRswDDmWKrIYwRRLKw7sOhMA1CVU2ZzlQ863aMs7GNtC8G5pz3EdnbRM07s
	qR0zRhwavYlO0vunSHDSEbE4nB1CCDQdtARE9CC+/TSbXj4Z6pkG7Ke/eoIfkrU9OQ0XTD/ZfuV
	MM0EdOidEBjRkAq0B/4fCyAvtWS9NUYbXrM1XgtPyatAubD6gdef3J+enEjR0nLDCc5Xq2JP2ZK
	5c4PhyugoVQSnGP8LwM+5S5bjLeeYDKgPPP5lHT02RJNHgQbr1j+2D6B2C+eFTcPZ0NSEd5urZx
	Z19Xm0p7VZ4DqVLxgbJwlOgBKGj4U5V5Bg13FAiMhII/HThGruHbJiA0qj6AQEjd1NCCP9HnGur
	LwpUBdQsHOX2uQvFZmFhrXH+jOgGE8MFAaRV07KFJokYos/5pfNX1Kjjq
X-Received: by 2002:a05:6870:678d:b0:465:8554:94b7 with SMTP id
 586e51a60fabf-51a77afe564mr2766141fac.12.1797955808325; Tue, 22 Dec 2026
 08:10:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:07 -0800
In-Reply-To: <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com> <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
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
Date: Tue, 22 Dec 2026 08:10:07 -0800
X-Gm-Features: Aa3M54pqT2MYQu71AUrZSOzUYgEr6UxOFuHjea5L7AhQdeKuuIEp4B_5kMdZrvA
Message-ID: <CANiBRxfdok190dkt0ZrmMsUr8zNdOyij2x=znUvT6w8+pJrxFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
To: krzk@kernel.org
Cc: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
	krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
	alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You miss PCLK (sfr0_ctrl)

The downstream Exynos7420 clock enum lists pclk_sfr0 (411) and
pclk_sfr1 (412) [1], while the downstream gate table only registers
ENABLE_PCLK_AUD bits 25 through 28 (uart, pcm, i2s and timer) and
omits both pclk_sfr0 and pclk_sfr1 [2]. I need to verify the
hardware gate bit for pclk_sfr0 before exposing it in clk-exynos7.c
and referencing sfr0_ctrl here.

> And DMAC looks like you merged DMA controller here.

Downstream exynos7420.dtsi [4] and lpass.c [3] list aclk_dmac and
aclk_sramc on the LPASS node and toggle them around the MEM, I2S and
DMA resets before disabling clk_dmac. In contrast, mainline
samsung,exynos5433-lpass.yaml puts CLK_ACLK_DMAC on the
dma-controller@11420000 child node as apb_pclk. I agree that putting
dmac on the LPASS parent node looks like merging the DMA controller
into it. I'll check whether dmac belongs solely on the
dma-controller child node and how the Exynos7420 reset path behaves
without it on the parent.

> Quite incomplete.

Agreed. I'll expand the Exynos7420 example with power-domains and
its child nodes (dma-controller, i2s and serial, matching
Exynos5433) before sending a v2.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L80
[2] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L3320-L3332
[3] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/sound/soc/samsung/lpass.c#L634-L641
[4] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L525-L550

Best regards,
Jiang Tianyou
