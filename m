Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491535;
	b=tVZPJ+MoICvXy/4RhBiu6UZlg3Ze1qxEa7dwwjhZpbhpRAspWBx+Xnq+jVW+K1kyJ4Nl
	 ajRAebAGDP9Q4uWOB+21pn4HcahG+mcYlkrsMQZ1N2wfbCCrirXylS6qEqVKG6gWhz0v5
	 RA3Sj2wO/p++aWD40Xj9AiEDM6s16lNFJq3k9I/yableBZxT6C/hOLcuiuf6WerGCCOKB
	 CVnqV9+/Hc0BfyY0BAwMws03+nFFMExj5TC4zo2xQ7rUszQRCTN0TE6z3k/qqgzm2Fmng
	 ER9r+0zAsZQnvPxeQtNIq6zglZCRjDtEBqaERNif7OzH8uLN21tV9kerJPIOtOSUZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491535;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=O1kF0CG1En8ab8tPAPJ3tZrg4wOd3821MzMrPZW5WaM=;
	b=AEoNdVgkZ6jMYUPRSFMEEaMrdu0plsBS5/5aYuN/oDH+rp+PcWAU3taaGdWdHyQNYlB8
	 r8PmmCsLrc8V8dugVfQhQkKRKJ58LNwha0y3xBy49xOU7RU8K2kmTfEIyn0tssbF1Bjcn
	 MEjl/Go/rAIjwrjaeQGncOhBcVI39nOTxqobat3BPEKnUdD4VRKgVn2tFB4Zlvp4/RluC
	 RD5KGag6z6v0v7/anU4I9EkekcDZ6gv5cZAIcrkCLAK5SHk8TaA3+yU20xPTS3HDI8/qq
	 E8zteBN9rT2O8N2p2Onuouo998a9LZiqHp99UXKLvAzAkiaBFQYWiBkQTSYMzNtMyvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLsBWLov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EECA606A31D;
	Thu, 17 Dec 2026 07:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLsBWLov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2691C1F00936;
	Thu, 17 Dec 2026 07:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491534;
	bh=O1kF0CG1En8ab8tPAPJ3tZrg4wOd3821MzMrPZW5WaM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SLsBWLoviyORB/7IiXpJcDcRLqxs1y2bom3T8GPeQDDdR+SMwaYgOgVbfxug0oZKj
	 7xj+TQtlbmdrp5A7lFa4TeKPX6u3HW5/hxPtOUvU1iqDSNGWHZ2l58tgiLBtt18AYa
	 QhzYp6A56G9TUuQjC/FsAaLLWyVL1mpMGRdXSnULX42cBAvt8fmqsWXfQSJfGhAe8u
	 +3I9nhtSAcJxygErvaGPLaqQAzNhgXcc5GeuEOfE6CeJj1hcXVWWyMEtm6PF2qic2w
	 24YbicjEiA4D76fc3AzcWkgkss8o/dIp6QlXpg87LjMoXjOzl8IGjO3o0jt4fHUx5f
	 dAY53GmiGFAZg==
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
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI
 controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Doug Anderson <dianders@chromium.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216094143.440240-2-vamshigajjela@google.com>
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com>
Date: Thu, 17 Dec 2026 08:12:11 +0100
Message-Id: <179749153113.21796.693056214841981390.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 15:11 +0530, Vamshi Gajjela wrote:
> Document the device tree bindings for the SmartDV Technologies MIPI SPMI
> master controller integrated in Google Tensor SoCs starting with the G5
> generation (codename: laguna, canonically written as "lga").
> 
> Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> ---
> Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> - Make "resets" optional (not required): Tensor G5 has two instances of
>   this controller IP: one exposes a reset line to the AP, while the
>   other has its reset managed internally by firmware. In v2 I had focused
>   on the AP-reset-exposed instance when marking "resets" required.
> - Add optional "interrupts" and "power-domains" properties.

Please send complete bindings, not partial ones which receive review
being later dropped.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
