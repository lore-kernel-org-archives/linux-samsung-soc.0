Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970129;
	b=qQTKZcQDEXpRBsE4VaNuQeby1dTXV9Dv511NVNWap/6xo2oKv3ZrtFUgrnTvxsbfeXn7
	 WDE2emon2NrqKEElFkxIwBSS4BjB2oQxMYXm7joePWYJZcxrWwiyjemNP1s8q98psBvAG
	 f6Vk9qkIoCDXAkVu058oMOatVbCJbkE4erh/5JI0uOOl4q5spPvHw75klGtx+yEPYZRTC
	 Kq0uwxSd7xXmdK4uX9aaG3NxxVFyOaVL5fjI9BHWi3fcpHL5R75TOLDhjddpZuxOEaXzh
	 ySprWUpFUhuBXHtWg5LUxhdk/SsPbxF0t/BdoNeCdRj581fX2RBH4gYad1LetRGiNLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
	b=FKNSx0fqtnAE7mY//It3n410nQ2lBUwQrL+vNa//3qWFZ1keJjaAHzc/T6aOMYyNmTRS
	 EHdDl2oVJuLk9ZV8YVKCJ6tiFKgs5bdRfARbJE0bgNHlei2NbKTUJ4AfLlWDbJTKefX4n
	 uJct210/l88Sfvi3wWf6fKhStBEFTlBQeVgfCMJGfJdctmpbF1xfROnyCzzg2DeEv4YEa
	 w1C1GLSlvwJV+Piz6SqW+goVkPATw53GwSEo0jJZ/7pqpmgcUhDQsTukrKe0xTsVG5CCP
	 Xt1V1hefro1YvUM2S86tpH2DwMLK1FPyI8EpYha1kwmSyWdl36mKARICwXDZpo2qVHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eKrWhRcL;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1388A606A334
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 20:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1388A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eKrWhRcL
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598afac7ebso180186966b.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970127; x=1798574927; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=eKrWhRcL3+1tCbEQ0trI3XQUkvjvxgs0yW21UjSHSDr4okZSI6vi49RGRS5sw9QvAu
         XFX2OWps+uAWoNHvupf2R2OkPOfiUGV7gmmFcd7Ea+XoL7tDopgxlWyqMm6W2NpHJo3f
         tyDy9BHamGCYki0gjr1aeDSP7bHIN4mOl8lTlFtLV/BHiaRYb+1pEj98UhN7xtiZODgD
         xHLsPoS+bLuc82Wj18lnVqH/vjGgFndGIHLNQV3TUeEqGNPPRuZS2fEB6IF7XO27HSzu
         vp2R+DXkX3pPfXeCSRyMTjlNGlsPKbz8GkrtiEoQ/z0QZVaW4z2+CUsXDF+Ct7W7p+PU
         fzVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970127; x=1798574927;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=t6SNDMbN3v+6wZvidbbXDZkUUj8/fyOSqA1KLgqR0P2jhGyAttIit9MNFF2SdLrrDb
         kBL2g7prG3FWagFWMpvq09S1Cj+EzeAOLw56IxBje5ebnXuswKDDmMcLoX02iBYYuIvo
         ud6vvrci5IN/MlrYdsxJdgFhHu/5TXDoGiiokHbDWehOwAnoQsnWeGxObXP3ObCttpRQ
         aoWgirwvv+ZKhW9y5E16kmTGq9IXntXv8u+PoIXxHckfvxEkyDJW1nFxWIGhlBWsG3oF
         bbrD3ZY+cf6Y96DVWahHMRuS+0b/NcvLUfXF4VtvzuHeAj8vvpFqymxnKNam4lC9PdHc
         K/gA==
X-Forwarded-Encrypted: i=1; AL+hErHYiUJg6VGIQJw2eVhZ86LL/cu7xd+sJIcm0so2vRB42OCz35fIFa/j+ZmNCz5SNiD52lkpXt8oCfEA0uLU2+DhxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUrLDG3Sp+vTGjFWQdt8XU2MhNGYudStV6pLcsIsXgIptJZyef
	HtETSxb5tRVnx9Uxb/b8RDVvBXUmDDwuSoVj/ENOeWHA6JfjcmRZmeRVVOF7T2oy5YU=
X-Gm-Gg: AZFdTZd6VVd7Jtyv5raBIkc4biFRVEOAu5J01AoNf3ARv7ZmHDXTWuFkQ/jJvvZ0CZd
	kNg1h4Ek4/bHTD0UEkbdsaqaRe7ByIDnRAiRc6Zt1OkqL6tK9GiTt5BTOlieRYzE6stcWMiW1tu
	wLdzFaJCv1E40VEiAzvJ+HrYJphqHPrJkubRtlF61Qzjaxj9dZ8rBWsVbOssq/VGzmR9AcgY3iB
	RloO7huEHyUhc3dlwbjCGZJSPX83T7sk1F/wKmlXJTpsMOhIZ10q6B6Np/YPgnJpTmj5d87ojrk
	qqn+h3bNLfEt5+EoQosBlMeSq0WvnpGS/i1e5xHGkHqbdI2SGBvvb8tfg5jukVfQiB4GlmsgYbA
	tSfr3X11AuN0xE8lOqGmf/X95uUoa+e4g3U0JxiWrN5tYuwFK29uCIxDIa00ewT4yqM02QoX8rP
	Ofw79ShZHqhA4VO/SI/22CWiUqYY8sgTbmXAq1SlrUebyOwMTH+NXNaviXMmhZY8d9SvjC+bL4O
	bWKcUfwA3yhZlyYup7jqDfBR5WGRPswcdauT9jmyssGGvNRBNgP2IBcvKtETo/+JqW6vD/BT4Uw
	/hJjleTvAkHsG+3nJMXE1+KaBSSiADGVV03mlMP1FNMEB2TaUOcKPt3i39/A+GMjqUvI6R4Qtbc
	RR6IxBpAZW068laUUP5VaaRRWdOkthyHjdrqoon0=
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr225601466b.0.1797970127474;
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] phy: phy-google-usb: fix module ownership and runtime
 PM lifecycle
Date: Tue, 22 Dec 2026 20:08:42 +0000
Message-Id: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAMrYKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Zz0RN3S4qSCjErdooJcXXNLI9OUVEsjC4NEcyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCloDzUcgAAAA==
X-Change-ID: 20261222-lga-usbphy-rpm-7925de9280a7
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

This series fixes four lifecycle bugs in the Google Tensor USB PHY
driver:

- UAF on module unload
- UAF on PHY probe-failure
- ensure PHY runtime PM works regardless of fw_devlink settings,
  runtime PM status matches the powered-on PM domain from probe attach,
  and clocks and resets are released only after devres destroys the
  child PHYs
- ensure gphy->dev cannot runtime-suspend while the PHYs remain
  initialized

Cheers,
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (4):
      phy: phy-google-usb: fix UAF on module unload
      phy: phy-google-usb: fix UAF on probe failure
      phy: phy-google-usb: fix runtime PM enable order
      phy: phy-google-usb: fix premature runtime suspend

 drivers/phy/phy-google-usb.c | 78 +++++++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 27 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261222-lga-usbphy-rpm-7925de9280a7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

