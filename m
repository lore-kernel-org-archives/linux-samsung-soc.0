Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589175;
	b=ZYt4at3D+bUUH1/X+iVFFB9qeOyn9ulPUrlr9xagzWuUjQKXyMWQBGiFCeMXojlS2S4U
	 s5b4dolutg00fAf5OuQ1ZdKFXYzFqvVGevF4dXK0EssvU689S8T1ESUvW6zi+4Kvk88LT
	 AOvhkku7pG0KrFk4IKc9QCGiB1prV+WvlOd03wF1Jv1BuQT2aPQgmbFJScmGT30VapRnO
	 vwKt9XEJAf11H+spgxYKXnRqRUXLwPPib9Ai37sq1beWow9sNgWAEMnXiGF8hzOLkQgFt
	 TH6NkxCnCnVVvOTAPcwTRXtwCeI4YtS3eR1/nnovyVI/93ng3cTxMXzF21S3h6NxpnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
	b=C3/DDfoRjukn1nlpNY3PT5xnF/wmChnu21rP7u4S5o/a2L+R6ZEMhetiZXhLtQISNTS0
	 MFkdF2aQE6nn/9gaHRx0j+hTQuZ6DeFkxONkYvqBqMyViKJprq9Vuq9eRz84DXYo6oiq/
	 nKcFn446FtpvtyXR4HkqcfmaiQOJVGA3oM5mHCumCBE5sq2MOP3CX3eMPmqHoECcIpBnv
	 zwev9k0N4tGoebxlnK1cA8vryDLnw7owTpuQjEbZ9YxOUQ9QM/S3nFNfR8/joyUCZbWve
	 gxf3Jhg8Il2E7Nle8GMyU2t7L8HDlKtViUYX9ECJg9zC87/SqflTvdGVUYZNcMNdi+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S1lrij7c;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A966C606A32F
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 10:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A966C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S1lrij7c
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so265405866b.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=S1lrij7cc4rbCRPXTIXpa8+0Z4CEu7E93wpYctyCQTf0pLaVUwrqlbNQj+YfC/xZig
         ewdieuRW7xFqJxt5rZZnM3fKaTjRTeB8jGiQJO8nlhtGG++SZ2KuYdXiynykZfm0W55J
         YLw2ZbMA8zUq+1IRCVq7DnI6+7lTvvI6GCEm8hdvK62Zc4uQhzDO3q4KcO2hnFHJDFox
         7FxWkuZAmpfLlhV2qJmODiYKuztF3T/nugM/854mEtmP7GWVbzdbOZtV5gACbVEO4nHe
         CNDpmz+kf+DfkrkASXMM+Ghy2YNClrxt/O8bvmzqbhIYap5ZERajCOtIeLudFS5TfCWM
         zJgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=e5PNUQu3+6soMeaeNc4dzgSYT0l8vZc431BuUZK/LT62SN+WWvII10LK5R22aWXrPZ
         MQ8do+vlIEp/bNXz5dwVQz1tSSfM3sM4HpUoR7HV+ZbnmOGgWHF4MtKMgY135ohARQ5S
         cBBvfvwMk20fE0HmZmrBWkff+ikHqjyh/WN21R1+jX6p3PdtNetCt3lx2gWiCwPTq0kq
         healAQ5MQNdhArbJH5nxZkpyTcTWMuTiTPiYcQ2fK2ILpITfeVJ4K8+/IQwfkfrK3w+E
         gjKFuIpsc4NYgau4WidW60/QXOxp+2C5/fDp9zZPLYeibFjSpApY8XitoVczxeWxmjX6
         SX3Q==
X-Forwarded-Encrypted: i=1; AL+hErEntkpQX0/w+mV7hBdI8Ky/kivDyjl0GM4OlbQ7J4V4rZ7ajCTukDRqMnTbG+A10Ki+vYXObaHVRgXXaaA5Sb2+jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxWvzES5Fx2k0ND2kKKKTPh0A9iWM8KNMiF0l4ScrRO/lPxch+
	tKznY0YN8fODKopAqAZFftkgq9/DaTB9nHTXTe4Ql2xVQmL5/W0x4vC55ALtQo3zD/Q=
X-Gm-Gg: AZFdTZf+Km/RfAdD2qapi+n+fSflFasFylR7HSTyS1VfjeyPxpz8oMw1yudl9VA3e1+
	DCPoSrS9rudr7ZL6cIB2Mr3S+7bZhqBfmvUWFwU1DBvhphFTxt2vdGpiqMVhY5qVAkKJWmaqAMn
	9icaIvzg9w/VI+MVRF8NIKBrMG23+Vv1eIHhOO7YHE6cVTCIE+LsjnGRlmxMH5cNqCiy69ZRN9k
	0IY3UZdtkYdB8E140aclaL9N33XzraVOXCj0wMnKc4LzcixlKU4OBM9cgc6SjnUR4d5LsYkGV1m
	/m6Ba7xS9yhCBXszgs2TvrmscAXJMD5wmoNsyVczBVaR0Gz9tjqzBTzhAGmQaubFuU3y6yXEbst
	fXChvV0+4Yy8LfpXnUujs4BNlFvo4EcZoF3Puxg4Gqo5SnA8931jdz00T1DRAMKSIkjDPZAA0WL
	XXJBIOrIFWL3SyL2P+z/DfaZaq6AF1gOZgj6VxjcOxvgO/U2cdAKy/G3EYPXy02qIy6XoU7Oy0s
	g+pdTDA6/OL1y8xQqa0lxM24i0yd4cCfM/iN4mywaY41cIclb+PQLFVI0DKCg1v6wo75aramDet
	z+OL5jQuvB10Q1TJUozqdjeQC+MEY5O8IeSOnhCnnkyuikd+S77VJV1dealmGeye+wJmWnfqobQ
	5yyvgnctsqAUD305JcNgsFCSxjhfnWs4QNBDkBTla
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr336453766b.38.1797589172973;
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v4 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Fri, 18 Dec 2026 10:19:30 +0000
Message-Id: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIALIIJWsC/43OTQrCMBAF4KuUrB3JTGJ/XHkPcZHEpA1IU5JaL
 KV3N7pREcTNwBt438zCko3eJrYvFhbt5JMPfQ5yUzDTqb614M85M+JUImIDbUKOcE0ahm6GkMv
 9qMbcAimNqR1Kx4mz3B+idf72tI+nnDufxhDn56kJH9t/1AkBQTthpM6Tanu4+F7FsA2xZQ92o
 jeKxC+KgIMQJTq1c9VOii9KvCjiP78SmaqVpgpJKymbD2pd1zs7Zf39WQEAAA==
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Hi,

This series contains two fixes for the USB 3.1 PIPE3 PHY initialization
on Google Tensor gs101:

1. Re-initialize the PIPE3 PHY from the Type-C orientation switch
   callback when the orientation changes while the PHY is already
   initialized. When a cable is connected during boot, the PHY can be
   initialized before the TCPC reports the orientation, and DWC3 runtime
   PM is forbidden by default. Without re-initializing, the SuperSpeed
   lanes stay programmed for the wrong orientation and the link comes up
   in high-speed only.

2. Apply the existing gs101_tunes_pipe3_postlock[] table once the PLL
   and CDR have locked. It disables the high-speed RX squelch detector
   in P3 / U3 to save power while the link is suspended. The table was
   added in commit 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos
   USBDRD 3.1 combo phy (HS & SS)") but never applied.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v4:
- Patch 1: Retry PIPE3 re-init on replug in the same orientation after
  a failed re-init (Sashiko)
- drop Reviewed-by tags on patch 1 due to this
- Patch 2 is unchanged from v3
- Link to v3: https://lore.kernel.org/r/20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org

Changes in v3:
- rebase onto next-20261208
- collect tags
- Link to v2: https://lore.kernel.org/r/20261123-gs101-usb-phy-orientation-v2-0-3361fa5f7543@linaro.org

Changes in v2:
- Add patch 2 to apply the existing gs101 postlock tuning table
  (PTS_PIPE3_POSTLOCK).
- Patch 1 is unchanged from v1.
- Link to v1: https://lore.kernel.org/r/20261119-gs101-usb-phy-orientation-v1-1-bf3c4bbf328e@linaro.org

---
André Draszik (2):
      phy: exynos5-usbdrd: gs101: re-init PIPE3 on orientation change
      phy: exynos5-usbdrd: apply gs101 postlock tuning

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 70 ++++++++++++++++++++++++++++++--
 1 file changed, 67 insertions(+), 3 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-gs101-usb-phy-orientation-44cc8f14f020

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

